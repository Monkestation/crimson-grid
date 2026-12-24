/datum/ai_controller/npc
	ai_movement = /datum/ai_movement/basic_avoidance
	movement_delay = 0.8 SECONDS

	ai_traits = parent_type::ai_traits | RUN_WHILE_UNWATCHED

	behavior_tree_json = "modular_darkpack/modules/human_npcs/code/ai/npc.bt.json"
	blackboard = list(
		BB_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
		BB_TARGET_MINIMUM_STAT = SOFT_CRIT,
		BB_FLEE_TARGETING_STRATEGY = /datum/targeting_strategy/basic,
		BB_ITEMS_BLACKLISTED = list(),
		BB_HUMAN_ATTRIBUTE_AGGRESSION = 10,
		BB_HUMAN_ATTRIBUTE_CONFIDENCE = 50,
		BB_HUMAN_ATTRIBUTE_ENERGY = 50,
		BB_HUMAN_ATTRIBUTE_RESPONSIBILITY = 50,
	)

	COOLDOWN_DECLARE(car_dodge)
	var/datum/weakref/dodged_car
	COOLDOWN_DECLARE(kill_credit)

/datum/ai_controller/npc/PossessPawn(atom/new_pawn)
	if(!isliving(new_pawn))
		return AI_CONTROLLER_INCOMPATIBLE
	RegisterSignal(new_pawn, COMSIG_MOB_MOVESPEED_UPDATED, PROC_REF(update_movespeed))

	var/mob/living/living_pawn = new_pawn
	movement_delay = living_pawn.cached_multiplicative_slowdown

	RegisterSignal(new_pawn, COMSIG_ATOM_WAS_ATTACKED, PROC_REF(on_attacked))
	RegisterSignal(new_pawn, COMSIG_LIVING_GET_PULLED, PROC_REF(on_get_pulled))
	RegisterSignals(new_pawn, list(COMSIG_LIVING_TRY_SYRINGE_INJECT, COMSIG_LIVING_TRY_SYRINGE_WITHDRAW), PROC_REF(on_try_syringe))
	RegisterSignal(new_pawn, COMSIG_CARBON_CUFF_ATTEMPTED, PROC_REF(on_attempt_cuff))
	RegisterSignal(new_pawn, COMSIG_LIVING_MOB_BUMPED, PROC_REF(handle_bumped))
	RegisterSignal(new_pawn, COMSIG_CARBON_HELP_ACT, PROC_REF(handle_helped))

	RegisterSignal(new_pawn, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))

	RegisterSignal(new_pawn, COMSIG_CAR_NEAR_IMPACT, PROC_REF(car_near_impact))

	RegisterSignal(new_pawn, COMSIG_LIVING_DEATH, PROC_REF(on_death))

	return ..()

/datum/ai_controller/npc/UnpossessPawn(destroy)
	UnregisterSignal(pawn, list(
		COMSIG_MOB_MOVESPEED_UPDATED,
		COMSIG_ATOM_WAS_ATTACKED,
		COMSIG_LIVING_GET_PULLED,
		COMSIG_LIVING_TRY_SYRINGE_INJECT,
		COMSIG_LIVING_TRY_SYRINGE_WITHDRAW,
		COMSIG_CARBON_CUFF_ATTEMPTED,
		COMSIG_LIVING_MOB_BUMPED,
		COMSIG_CARBON_HELP_ACT,
		COMSIG_ATOM_EXAMINE,
		COMSIG_CAR_NEAR_IMPACT,
		COMSIG_LIVING_DEATH,
	))

	return ..()

/datum/ai_controller/npc/proc/update_movespeed(mob/living/pawn)
	SIGNAL_HANDLER
	movement_delay = pawn.cached_multiplicative_slowdown

/datum/ai_controller/npc/on_stat_changed(mob/living/source, new_stat)
	. = ..()
	update_able_to_run()

/datum/ai_controller/npc/setup_able_to_run()
	. = ..()
	RegisterSignal(pawn, COMSIG_MOB_INCAPACITATE_CHANGED, PROC_REF(update_able_to_run))

/datum/ai_controller/npc/clear_able_to_run()
	UnregisterSignal(pawn, list(COMSIG_MOB_INCAPACITATE_CHANGED, COMSIG_MOB_STATCHANGE))
	return ..()

/datum/ai_controller/npc/get_able_to_run()
	var/mob/living/living_pawn = pawn

	if(INCAPACITATED_IGNORING(living_pawn, INCAPABLE_RESTRAINTS|INCAPABLE_STASIS|INCAPABLE_GRAB))
		return AI_UNABLE_TO_RUN
	return ..()

/datum/ai_controller/npc/note_unreachable_target(atom/target)
	if(QDELETED(target) || LAZYACCESS(blackboard[BB_TEMPORARY_IGNORE_LIST], target))
		return
	set_blackboard_key_assoc_lazylist(BB_TEMPORARY_IGNORE_LIST, target, TRUE)
	addtimer(CALLBACK(src, PROC_REF(retry_unreachable_target), WEAKREF(target)), 15 SECONDS)

/datum/ai_controller/npc/proc/retry_unreachable_target(datum/weakref/target_ref)
	var/atom/target = target_ref.resolve()
	if(target)
		remove_from_blackboard_lazylist_key(BB_TEMPORARY_IGNORE_LIST, target)

/datum/ai_controller/npc/proc/retaliate(mob/living/living_mob, rep_loss = 25)
	if(QDELETED(living_mob) || living_mob == pawn)
		return

	set_blackboard_key_assoc_lazylist(BB_BASIC_MOB_RETALIATE_LIST, living_mob, world.time)
	if(rep_loss)
		change_npc_reputation(living_mob, -rep_loss)

/datum/bt_node/ai_behavior/acquire_target/target_from_retaliate_list/npc
	target_loss_distance = 0
	vision_range = DEFAULT_BASIC_FLEE_DISTANCE
	check_faction = TRUE
	targeting_strategy = /datum/targeting_strategy/basic/npc_attack

/datum/bt_node/ai_behavior/acquire_target/target_from_retaliate_list/npc/can_search(datum/ai_controller/controller)
	var/list/attackers = controller.blackboard[BB_BASIC_MOB_RETALIATE_LIST]
	for(var/atom/attacker as anything in attackers)
		if(attackers[attacker] + NPC_RETALIATION_DURATION > world.time)
			continue
		var/mob/living/carbon/human/human_attacker = astype(attacker)
		if(human_attacker?.warrant && istype(controller.pawn, /mob/living/carbon/human/npc/police))
			controller.remove_from_blackboard_lazylist_key(BB_BASIC_MOB_RETALIATE_LIST, attacker)
		else
			controller.forget_target(attacker)
	return length(attackers) || controller.blackboard_key_exists(target_key)

/datum/ai_controller/npc/proc/react_annoyed(mob/living/annoyer, rep_loss = 5)
	if(!able_to_run)
		return

	if(rep_loss)
		change_npc_reputation(annoyer, -rep_loss)
	var/last_annoyed = blackboard[BB_LAST_ANNOYED]
	if(!isnull(last_annoyed) && world.time < last_annoyed + 5 SECONDS)
		return
	set_blackboard_key(BB_LAST_ANNOYED, world.time)
	set_blackboard_key(BB_CURRENT_ANNOYER, annoyer)

/datum/ai_controller/npc/proc/record_attacker(atom/attacker)
	set_blackboard_key(BB_LAST_ATTACKER, attacker)
	COOLDOWN_START(src, kill_credit, 30 SECONDS)

/datum/ai_controller/npc/proc/on_attacked(mob/living/source, mob/attacker, attack_flags)
	SIGNAL_HANDLER

	if(source.stat == DEAD || attacker == source || QDELETED(attacker))
		return
	if(attack_flags & ATTACKER_DAMAGING_ATTACK)
		record_attacker(attacker)
		alert_crime_bystanders(CRIME_BATTERY, pawn, attacker)
		if((get_npc_reputation(attacker) < 100) && prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
			retaliate(attacker)
	else
		if((get_npc_reputation(attacker) < 75) && prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
			retaliate(attacker)

/datum/ai_controller/npc/proc/on_get_pulled(mob/living/source, mob/living/puller)
	SIGNAL_HANDLER
	if(get_npc_reputation(puller) >= 75)
		return

	if(!source.incapacitated && prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 0.75))
		retaliate(puller)
	else
		react_annoyed(puller)

/datum/ai_controller/npc/proc/on_try_syringe(datum/source, mob/user)
	SIGNAL_HANDLER
	if(get_npc_reputation(user) >= 100)
		return
	if(prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
		retaliate(user)
	else
		react_annoyed(user)

/datum/ai_controller/npc/proc/on_attempt_cuff(datum/source, mob/user)
	SIGNAL_HANDLER
	if(get_npc_reputation(user) >= 100)
		return
	if(prob(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) * 1.5))
		retaliate(user)
	else
		react_annoyed(user)

/datum/ai_controller/npc/proc/handle_bumped(mob/living/carbon/human/npc/source, mob/living/bumping)
	SIGNAL_HANDLER

	if(get_npc_reputation(bumping) >= 75)
		return

	if (bumping.can_mobswap_with(source) && prob(25))
		return

	react_annoyed(bumping, 0)

/datum/ai_controller/npc/proc/handle_helped(mob/living/carbon/human/npc/source, mob/living/helper)
	SIGNAL_HANDLER

	if(get_npc_reputation(helper) >= 75)
		return

	react_annoyed(helper)


/datum/ai_controller/npc/proc/on_examine(atom/movable/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/user_reputation = get_npc_reputation(user)
	if(!isnull(user_reputation) && (user != source) && isliving(user))
		var/opinion_string
		switch(user_reputation)
			if(-INFINITY to NPC_REPUTATION_LEVEL_TERRIBLE)
				opinion_string = "horrible"
			if(NPC_REPUTATION_LEVEL_TERRIBLE to NPC_REPUTATION_LEVEL_BAD-1)
				opinion_string = "terrible"
			if(NPC_REPUTATION_LEVEL_BAD to NPC_REPUTATION_LEVEL_NORMAL-1)
				opinion_string = "bad"
			if(NPC_REPUTATION_LEVEL_NORMAL to NPC_REPUTATION_LEVEL_GOOD-1)
				opinion_string = "normal"
			if(NPC_REPUTATION_LEVEL_GOOD to NPC_REPUTATION_LEVEL_GREAT-1)
				opinion_string = "good"
			if(NPC_REPUTATION_LEVEL_GREAT to INFINITY)
				opinion_string = "great"
		examine_list += span_notice("They think you're [EXAMINE_HINT("[opinion_string]")].")


/datum/ai_controller/proc/get_npc_attribute(target_key)
	if(target_key in blackboard)
		return clamp(blackboard[target_key], 0, 100)
	return 50

/datum/ai_controller/proc/get_npc_reputation(mob/living/target, target_key = BB_HUMAN_ASSOC_ATTRIBUTE_REPUTATION)
	if(target == pawn)
		return 100

	if(!istype(target))
		return NPC_STARTING_REPUTATION

	. = NPC_STARTING_REPUTATION + LAZYACCESS(blackboard[target_key], target)

	var/atom/movable/movable_pawn = astype(pawn)
	if(movable_pawn?.faction_check_atom(target))
		. += 25

	var/mob/living/carbon/human/human_target = astype(target)
	// Im quite fond of the goverment...
	if(human_target && (get_npc_attribute(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY) > NPC_RESPONSIBILITY_CRIMINAL))
		if(human_target.wear_id && istype(human_target.wear_id, /obj/item/card/police))
			. += 25
		if(ismundane(pawn) && human_target.wear_id && istype(human_target.wear_id, /obj/item/card/clinic))
			. += 25

	var/highest_social_attribute = target.st_get_stat(STAT_CHARISMA)
	if(target.st_get_stat(STAT_MANIPULATION) > highest_social_attribute)
		highest_social_attribute = target.st_get_stat(STAT_MANIPULATION)
	if(target.st_get_stat(STAT_APPEARANCE) > highest_social_attribute)
		highest_social_attribute = target.st_get_stat(STAT_APPEARANCE)
	if(highest_social_attribute)
		. += highest_social_attribute * 5

	var/social_ability = target.st_get_stat(blackboard[BB_FAVORED_SOCIAL_ABILITY] || STAT_EXPRESSION)
	if(social_ability)
		. += social_ability * 5

	. = clamp(., 0, 100)

/datum/ai_controller/proc/change_npc_reputation(mob/living/target, reputation_change, target_key = BB_HUMAN_ASSOC_ATTRIBUTE_REPUTATION)
	if(target == pawn)
		return

	add_blackboard_key_assoc_lazylist(target_key, target, reputation_change)


/datum/ai_controller/npc/proc/car_near_impact(atom/source, obj/darkpack_car/car)
	SIGNAL_HANDLER

	if(!able_to_run || (!COOLDOWN_FINISHED(src, car_dodge) && dodged_car?.resolve() == car))
		return
	set_blackboard_key(BB_INCOMING_CAR, car)

/datum/ai_controller/npc/proc/can_return_home()
	if(!dodged_car)
		return TRUE
	if(!COOLDOWN_FINISHED(src, car_dodge))
		return FALSE
	var/obj/darkpack_car/car = dodged_car.resolve()
	if(car?.threatens_turf(blackboard[BB_CURRENT_HOME]))
		return FALSE
	dodged_car = null
	return TRUE

/datum/ai_controller/npc/proc/on_death(mob/living/target, gibbed)
	SIGNAL_HANDLER

	var/mob/living/last_attacker = blackboard[BB_LAST_ATTACKER]
	clear_blackboard_key(BB_LAST_ATTACKER)
	if(QDELETED(last_attacker) || COOLDOWN_FINISHED(src, kill_credit))
		return

	var/turf/victim_turf = get_turf(target)
	var/turf/attacker_turf = get_turf(last_attacker)
	if(!victim_turf || victim_turf.z != attacker_turf?.z || get_dist(victim_turf, attacker_turf) >= 10)
		return

	if(get_npc_attribute(BB_HUMAN_ATTRIBUTE_AGGRESSION) >= 75) // Im lowkey evil. Players and cops dont care if i bite it..
		return

	punish_killer(last_attacker)


/datum/ai_controller/npc/proc/punish_killer(mob/living/carbon/human/killer)
	if(!istype(killer))
		return

	if(!blackboard[BB_KILLED_BY_OVERFEEDING])
		SEND_SIGNAL(killer, COMSIG_PATH_HIT, -1, 0, FALSE, 8)
	killer.killed_count += 1
	if(!killer.warrant && !killer.ignores_warrant)
		if(killer.killed_count >= 5)
			killer.warrant = TRUE
			SEND_SOUND(killer, sound('modular_darkpack/modules/deprecated/sounds/suspect.ogg', volume = 75))
			to_chat(killer, span_userdanger("<b>POLICE ASSAULT IN PROGRESS</b>"))
		else
			SEND_SOUND(killer, sound('modular_darkpack/modules/deprecated/sounds/sus.ogg', volume = 75))
			to_chat(killer, span_userdanger("<b>SUSPICIOUS ACTION (murder)</b>"))
