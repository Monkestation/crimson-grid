/datum/bt_node/ai_behavior/set_combat_mode
	var/combat_bool = TRUE

/datum/bt_node/ai_behavior/set_combat_mode/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/living_pawn = astype(controller.pawn)
	living_pawn?.set_combat_mode(combat_bool)
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED


/// Warrants and retaliation can select a target who shares the NPC's faction.
/datum/targeting_strategy/basic/npc_attack
	ignore_faction = TRUE

/datum/bt_node/ai_behavior/human_attack_mob
	var/target_key
	/// seconds_per_tick from the perform() that kicked off the current async attack.
	VAR_PRIVATE/attack_seconds_per_tick = 0
	/// Weapon snapshot from the perform() that kicked off the current async attack.
	VAR_PRIVATE/obj/item/attack_holding_weapon

/datum/bt_node/ai_behavior/human_attack_mob/perform(seconds_per_tick, datum/ai_controller/controller)
	var/async_flags = handle_async()
	if(async_flags)
		return async_flags

	var/mob/living/living_pawn = controller.pawn
	if(living_pawn.next_move > world.time)
		return AI_BEHAVIOR_FAILED

	var/mob/living/target = controller.blackboard[target_key]
	var/datum/targeting_strategy/strategy = GET_TARGETING_STRATEGY(/datum/targeting_strategy/basic/npc_attack)
	if(!istype(target) || target == living_pawn || QDELETED(target))
		return AI_BEHAVIOR_FAILED
	if(!strategy.is_valid_target(living_pawn, target, /datum/bt_node/ai_behavior/acquire_target::vision_range, controller))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/obj/item/holding_weapon
	for(var/obj/item/potential_weapon as anything in target.get_held_items())
		if(!(potential_weapon.item_flags & ABSTRACT))
			holding_weapon = potential_weapon
			break

	attack_seconds_per_tick = seconds_per_tick
	attack_holding_weapon = holding_weapon
	return start_async()

/datum/bt_node/ai_behavior/human_attack_mob/perform_async(datum/ai_controller/controller)
	var/mob/living/target = controller.blackboard[target_key]
	var/seconds_per_tick = attack_seconds_per_tick
	var/obj/item/holding_weapon = attack_holding_weapon
	var/attack_results = human_attack(controller, target, seconds_per_tick, holding_weapon && SPT_PROB(NPC_ATTACK_DISARM_PROB, seconds_per_tick), holding_weapon)
	if(!async_still_valid())
		return
	finish_async(attack_results ? AI_BEHAVIOR_SUCCEEDED : AI_BEHAVIOR_FAILED)

/datum/bt_node/ai_behavior/human_attack_mob/finish_action(datum/ai_controller/controller, succeeded)
	. = ..()
	attack_seconds_per_tick = 0
	attack_holding_weapon = null

/datum/bt_node/ai_behavior/human_attack_mob/proc/human_attack(datum/ai_controller/controller, mob/living/target, seconds_per_tick, disarm, holding_weapon)
	var/mob/living/living_pawn = controller.pawn
	living_pawn.face_atom(target)

	var/obj/item/potential_weapon = living_pawn.is_holding_item_of_type(/obj/item)

	if(target.IsReachableBy(living_pawn, potential_weapon?.reach))
		if(isnull(potential_weapon))
			controller.ai_interact(target = target, modifiers = disarm ? list(RIGHT_CLICK = TRUE) : null, combat_mode = TRUE)
			if(disarm && !isnull(holding_weapon) && controller.blackboard[BB_ITEMS_BLACKLISTED][holding_weapon])
				controller.remove_thing_from_blackboard_key(BB_ITEMS_BLACKLISTED, holding_weapon)
		else
			if(potential_weapon != living_pawn.get_active_held_item())
				living_pawn.swap_hand(living_pawn.get_inactive_hand_index())
			var/obj/item/gun/held_gun = astype(potential_weapon)
			var/bash = held_gun && !held_gun.can_shoot()
			controller.ai_interact(target = target, modifiers = bash ? list(RIGHT_CLICK = TRUE) : null, combat_mode = TRUE)
		return TRUE

	if(!potential_weapon)
		return FALSE

	// target out of melee reach — try ranged or throw
	var/obj/item/gun/gun
	for(var/obj/item/gun/held_gun in living_pawn.get_hand_slots())
		if(held_gun.can_shoot())
			gun = held_gun
			break
	if(!gun)
		var/obj/item/throwable = living_pawn.get_active_held_item()
		if(!throwable || isgun(throwable) || prob(95))
			return FALSE

	var/atom/real_target = target
	if(prob(10)) // artificial miss
		real_target = pick(oview(2, target))

	if(gun)
		if(gun != living_pawn.get_active_held_item())
			living_pawn.swap_hand(living_pawn.get_held_index_of_item(gun))
		return controller.ai_interact(target = real_target, combat_mode = TRUE)

	return living_pawn.throw_item(real_target)


/// Prepare the held item for immeditate combat
/datum/bt_node/ai_behavior/human_ready_weapon
	time_between_perform = 2 SECONDS

/datum/bt_node/ai_behavior/human_ready_weapon/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn

	if(living_pawn.next_move > world.time)
		return AI_BEHAVIOR_FAILED

	var/obj/item/gun/ballistic/firearm = living_pawn.is_holding_item_of_type(/obj/item/gun/ballistic)
	var/obj/item/potential_weapon = firearm || living_pawn.is_holding_item_of_type(/obj/item)
	if(!potential_weapon)
		return AI_BEHAVIOR_FAILED

	var/datum/component/two_handed/twohanded = potential_weapon.GetComponent(/datum/component/two_handed)
	if(twohanded && !twohanded.wielded)
		twohanded.wield(living_pawn)
		return twohanded.wielded ? AI_BEHAVIOR_SUCCEEDED : (AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED)
	var/datum/component/transforming/transforming = potential_weapon.GetComponent(/datum/component/transforming)
	if(transforming && !transforming.active)
		transforming.set_active(potential_weapon)
		return AI_BEHAVIOR_SUCCEEDED

	if(firearm && !firearm.can_shoot())
		if(handle_gun(firearm, controller))
			return AI_BEHAVIOR_SUCCEEDED
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	return AI_BEHAVIOR_FAILED

/datum/bt_node/ai_behavior/human_ready_weapon/proc/handle_gun(obj/item/gun/ballistic/weapon, datum/ai_controller/controller)
	if(!weapon.magazine?.ammo_count(FALSE))
		return try_reload(weapon, controller)

	if(weapon.bolt_type == BOLT_TYPE_NO_BOLT)
		weapon.chamber_round()
	else if(weapon.bolt_type == BOLT_TYPE_LOCKING && weapon.bolt_locked)
		weapon.drop_bolt(controller.pawn)
	else
		weapon.rack(controller.pawn)
	return TRUE

/datum/bt_node/ai_behavior/human_ready_weapon/proc/try_reload(obj/item/gun/ballistic/weapon, datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	var/obj/item/ammo = weapon.find_npc_ammo(living_pawn)
	if(!ammo)
		return FALSE
	if(weapon.internal_magazine)
		return weapon.load_gun(ammo, living_pawn)
	if(!weapon.magazine)
		return weapon.insert_magazine(living_pawn, ammo)
	weapon.eject_magazine(living_pawn, TRUE, ammo, mag_retention = FALSE)
	return weapon.magazine == ammo

/obj/item/gun/ballistic/proc/find_npc_ammo(mob/living/user)
	var/list/possible_ammo = user.get_equipped_items(INCLUDE_POCKETS|INCLUDE_HELD)
	for(var/obj/item/storage/backpack/backpack in possible_ammo)
		possible_ammo += backpack.contents

	if(internal_magazine)
		for(var/obj/item/ammo_casing/round in possible_ammo)
			if(round.loaded_projectile && magazine?.is_compatible_round(round))
				return round
		return null

	for(var/obj/item/ammo_box/magazine/spare in possible_ammo)
		if(istype(spare, accepted_magazine_type) && spare.ammo_count(FALSE))
			return spare
	return null


/datum/bt_node/ai_behavior/human_stow_weapon
	time_between_perform = 2 SECONDS
	var/owned_items_key = BB_ITEMS_OWNED

/datum/bt_node/ai_behavior/human_stow_weapon/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	if(!living_pawn.is_holding_items())
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	for(var/index in 1 to living_pawn.get_num_hand_slots())
		var/obj/item/held_item = living_pawn.get_item_for_held_index(index)
		if(!held_item)
			continue
		if(!(held_item in controller.blackboard[owned_items_key]))
			if(prob(controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY)))
				if(living_pawn.dropItemToGround(held_item))
					return AI_BEHAVIOR_SUCCEEDED
				continue
			controller.add_blackboard_key_lazylist(owned_items_key, held_item)

		var/datum/component/transforming/transforming = held_item.GetComponent(/datum/component/transforming)
		if(transforming?.active)
			transforming.set_inactive(held_item)
			return AI_BEHAVIOR_SUCCEEDED

		if(held_item.equip_to_best_slot(living_pawn))
			return AI_BEHAVIOR_SUCCEEDED

	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
