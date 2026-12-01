/datum/discipline/path/mastery_of_mortal_shell
	name = "mastery_of_mortal_shell"
	desc = "..."
	icon_state = "mortalshell"
	icon = 'modular_vcg/modules/paths/icons/paths.dmi'
	power_type = /datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell
	name = "mastery of mortal shell Power Name"
	desc = "mastery of mortal shell Power Description"

	effect_sound = 'sound/effects/magic/repulse.ogg'

/datum/status_effect/mastery_of_mortal_shell
	id = "mastery_of_mortal_shell"
	status_type = STATUS_EFFECT_REFRESH
	alert_type = null
	/// Max duration we can have
	var/max_duration = 30 SECONDS

/datum/status_effect/mastery_of_mortal_shell/on_creation(mob/living/new_owner, success_count)
	. = ..()
	for(var/datum/status_effect/mastery_of_mortal_shell/old_status in new_owner.status_effects)
		if(old_status.id != id)
			qdel(old_status)

	if(success_count)
		// Let's not make it last forever
		duration = min(success_count * 1 TURNS, max_duration)

/datum/status_effect/mastery_of_mortal_shell/refresh(effect, success_count)
	duration = min(duration + (success_count * 1 TURNS), max_duration)

// LEVEL 1
/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/one
	name = "Vertigo"
	desc = "A single touch invokes disorientation and dizziness in the target. All of victim's physical actions also gain +1 difficulty for the duration."
	level = 1
	cooldown_length = 3 TURNS
	target_type = TARGET_LIVING
	check_flags = DISC_CHECK_FREE_HAND | DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_TORPORED
	range = 1
	hostile = FALSE
	violates_masquerade = FALSE

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/one/activate(atom/target)
	. = ..()
	if(.)
		return
	var/mob/living/living_target = target
	living_target.apply_status_effect(/datum/status_effect/mastery_of_mortal_shell/vertigo, success_count)

/datum/status_effect/mastery_of_mortal_shell/vertigo
	id = "vertigo"

/datum/status_effect/mastery_of_mortal_shell/vertigo/on_apply()
	. = ..()
	owner.set_eye_blur_if_lower(5 SECONDS)
	owner.set_confusion_if_lower(5 SECONDS)
	owner.set_dizzy_if_lower(5 SECONDS)

	to_chat(owner, span_warning("You suddenly feel dizzy and disoriented!"))
	RegisterSignal(owner, COMSIG_LIVING_PRE_DICE_ROLLED, PROC_REF(on_dice_rolled))

/datum/status_effect/mastery_of_mortal_shell/vertigo/tick(seconds_between_ticks)
	if(SPT_PROB(30, seconds_between_ticks))
		owner.set_eye_blur_if_lower(5 SECONDS * seconds_between_ticks)
		owner.set_confusion_if_lower(5 SECONDS * seconds_between_ticks)
		owner.set_dizzy_if_lower(5 SECONDS * seconds_between_ticks)

/datum/status_effect/mastery_of_mortal_shell/vertigo/on_remove()
	. = ..()
	to_chat(owner, span_notice("You no longer feel dizzy."))
	UnregisterSignal(owner, COMSIG_LIVING_PRE_DICE_ROLLED)

/datum/status_effect/mastery_of_mortal_shell/vertigo/proc/on_dice_rolled(mob/living/roller, datum/storyteller_roll/roll_datum, atom/target, atom/using_item, bonus, difficulty)
	SIGNAL_HANDLER
	// Suffer +1 difficulty penalty to physical rolls
	if((STAT_STRENGTH in roll_datum.applicable_stats) || (STAT_DEXTERITY in roll_datum.applicable_stats) || (STAT_STAMINA in roll_datum.applicable_stats))
		*difficulty += 1

// LEVEL 2
/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/two
	name = "Contortion"
	desc = "By making physical contact with one of the target's limbs it renders it useless. \
		Depending on the limb actions either gain +1 difficulty to physical actions or +3 difficulty to social rolls if power was used on the head."
	level = 2
	cooldown_length = 3 TURNS
	target_type = TARGET_LIVING
	check_flags = DISC_CHECK_FREE_HAND | DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_TORPORED
	range = 1
	hostile = TRUE
	violates_masquerade = TRUE

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/two/can_activate(atom/target)
	. = ..()
	if (!.)
		return
	var/selected_area = check_zone(owner.zone_selected)
	if(!(selected_area in list(BODY_ZONE_HEAD, BODY_ZONE_L_ARM, BODY_ZONE_L_LEG, BODY_ZONE_R_ARM, BODY_ZONE_R_LEG)))
		to_chat(owner, span_warning("You must target head, arms, or legs!"))
		return FALSE

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/two/activate(atom/target)
	. = ..()
	if(.)
		return
	var/selected_area = check_zone(owner.zone_selected)
	var/mob/living/living_target = target
	living_target.apply_status_effect(/datum/status_effect/mastery_of_mortal_shell/contortion, success_count, selected_area)

/datum/status_effect/mastery_of_mortal_shell/contortion
	id = "contortion"
	/// target body zone
	var/body_zone

/datum/status_effect/mastery_of_mortal_shell/contortion/on_creation(mob/living/new_owner, success_count, body_zone)
	src.body_zone = body_zone
	return ..()

/datum/status_effect/mastery_of_mortal_shell/contortion/on_apply()
	. = ..()
	do_bodyzone_effect(body_zone)

	RegisterSignal(owner, COMSIG_LIVING_PRE_DICE_ROLLED, PROC_REF(on_dice_rolled))

/datum/status_effect/mastery_of_mortal_shell/contortion/on_remove()
	. = ..()
	owner.remove_traits(list(TRAIT_PARALYSIS_R_ARM, TRAIT_PARALYSIS_L_ARM, TRAIT_PARALYSIS_R_LEG, TRAIT_PARALYSIS_L_LEG), TRAIT_STATUS_EFFECT(src))
	UnregisterSignal(owner, COMSIG_LIVING_PRE_DICE_ROLLED)

/datum/status_effect/mastery_of_mortal_shell/contortion/refresh(effect, success_count, new_body_zone)
	if(body_zone == new_body_zone)
		return ..()
	owner.remove_traits(list(TRAIT_PARALYSIS_R_ARM, TRAIT_PARALYSIS_L_ARM, TRAIT_PARALYSIS_R_LEG, TRAIT_PARALYSIS_L_LEG), TRAIT_STATUS_EFFECT(src))
	body_zone = new_body_zone
	duration = success_count * 1 TURNS
	do_bodyzone_effect(body_zone)

/datum/status_effect/mastery_of_mortal_shell/contortion/tick(seconds_between_ticks)
	if(body_zone == BODY_ZONE_HEAD)
		owner.set_slurring_if_lower(5 SECONDS * seconds_between_ticks)

/datum/status_effect/mastery_of_mortal_shell/contortion/proc/do_bodyzone_effect(zone)
	switch(zone)
		if(BODY_ZONE_L_LEG)
			ADD_TRAIT(owner, TRAIT_PARALYSIS_L_LEG, TRAIT_STATUS_EFFECT(src))
		if(BODY_ZONE_R_LEG)
			ADD_TRAIT(owner, TRAIT_PARALYSIS_R_LEG, TRAIT_STATUS_EFFECT(src))
		if(BODY_ZONE_L_ARM)
			ADD_TRAIT(owner, TRAIT_PARALYSIS_L_ARM, TRAIT_STATUS_EFFECT(src))
		if(BODY_ZONE_R_ARM)
			ADD_TRAIT(owner, TRAIT_PARALYSIS_R_ARM, TRAIT_STATUS_EFFECT(src))

	to_chat(owner, span_danger("Your [parse_zone(zone)] convulses and shuts down!"))

/datum/status_effect/mastery_of_mortal_shell/contortion/proc/on_dice_rolled(mob/living/roller, datum/storyteller_roll/roll_datum, atom/target, atom/using_item, bonus, difficulty)
	SIGNAL_HANDLER

	// Rolls would normally increase by 3, but we already apply paralysis so it's not needed
	// Strength, melee and brawl penalty for arms
	if(body_zone == BODY_ZONE_R_ARM || body_zone == BODY_ZONE_L_ARM)
		if((STAT_STRENGTH in roll_datum.applicable_stats) || (STAT_MELEE in roll_datum.applicable_stats) || (STAT_BRAWL in roll_datum.applicable_stats))
			*difficulty += 1
	// Dexterity and Athletics penalty for legs
	else if(body_zone == BODY_ZONE_R_LEG || body_zone == BODY_ZONE_L_LEG)
		if((STAT_DEXTERITY in roll_datum.applicable_stats) || (STAT_ATHLETICS in roll_datum.applicable_stats))
			*difficulty += 1
	// Head affected by the power makes the person lose in social rolls
	else if(body_zone == BODY_ZONE_HEAD)
		if((STAT_CHARISMA in roll_datum.applicable_stats) || (STAT_PERFORMANCE in roll_datum.applicable_stats) || (STAT_APPEARANCE in roll_datum.applicable_stats))
			*difficulty += 3

// LEVEL 3
/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/three
	name = "Seizure"

	level = 3
	cooldown_length = 3 TURNS
	target_type = TARGET_LIVING
	check_flags = DISC_CHECK_FREE_HAND | DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_TORPORED
	range = 1
	hostile = TRUE
	violates_masquerade = TRUE

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/three/activate(atom/target)
	. = ..()
	if(.)
		return
	var/mob/living/living_target = target
	living_target.apply_status_effect(/datum/status_effect/mastery_of_mortal_shell/seizure, success_count)

/datum/status_effect/mastery_of_mortal_shell/seizure
	id = "seizure"
	/// cooldown for the damage we do per turn
	COOLDOWN_DECLARE(damage_cooldown)
	/// emote cooldown so we don't spam it
	COOLDOWN_DECLARE(emote_cooldown)
	/// damage we do per turn
	var/damage_per_turn = 1 TTRPG_DAMAGE

/datum/status_effect/mastery_of_mortal_shell/seizure/on_apply()
	. = ..()
	RegisterSignal(owner, COMSIG_LIVING_PRE_DICE_ROLLED, PROC_REF(on_dice_rolled))
	owner.Knockdown(15 SECONDS)
	owner.Paralyze(5 SECONDS)
	owner.set_jitter_if_lower(5 SECONDS)
	owner.set_stutter_if_lower(10 SECONDS)

	owner.visible_message(span_warning("[owner]'s body violently convulses!"),
						span_danger("Pain overwhelms you as muscles around your body tighten uncontrollably!"))

/datum/status_effect/mastery_of_mortal_shell/seizure/tick(seconds_between_ticks)
	if(SPT_PROB(45, seconds_between_ticks))
		owner.Paralyze(3 SECONDS)
		owner.set_jitter_if_lower(5 SECONDS)
		if(COOLDOWN_FINISHED(src, emote_cooldown))
			owner.emote("twitch")
			COOLDOWN_START(src, emote_cooldown, 5 SECONDS)

	// It's stated that mortals can chocke to their deaths when under effects of seizure
	if(SPT_PROB(5, seconds_between_ticks))
		owner.adjust_oxy_loss(60)
		owner.set_stutter_if_lower(10 SECONDS)
		to_chat(owner, span_danger("You choke as your tongue cuts off your air supply!"))
		owner.emote(pick("gag", "choke"))

	// one bashing damage every turn
	if(COOLDOWN_FINISHED(src, damage_cooldown))
		to_chat(owner, span_danger("Your body convulses and twists itself!"))
		owner.apply_damage(damage_per_turn, BRUTE)
		COOLDOWN_START(src, damage_cooldown, 1 TURNS)

/datum/status_effect/mastery_of_mortal_shell/seizure/on_remove()
	. = ..()
	UnregisterSignal(owner, COMSIG_LIVING_PRE_DICE_ROLLED)

/datum/status_effect/mastery_of_mortal_shell/seizure/proc/on_dice_rolled(mob/living/roller, datum/storyteller_roll/roll_datum, atom/target, atom/using_item, bonus, difficulty)
	SIGNAL_HANDLER

	if((STAT_STRENGTH in roll_datum.applicable_stats) || (STAT_DEXTERITY in roll_datum.applicable_stats) || (STAT_STAMINA in roll_datum.applicable_stats))
		*difficulty += 2

// LEVEL 4
/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/four
	name = "Body Failure"

	level = 4
	cooldown_length = 3 TURNS
	target_type = TARGET_LIVING
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_TORPORED | DISC_CHECK_SEE
	range = 8
	hostile = TRUE
	violates_masquerade = TRUE

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/four/activate(atom/target)
	. = ..()
	if(.)
		return
	var/mob/living/living_target = target
	living_target.apply_status_effect(/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure, null, owner)

// body failure is basically seizure but more severe
/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure
	id = "body_failure"
	duration = STATUS_EFFECT_PERMANENT
	damage_per_turn = 1 LETHAL_TTRPG_DAMAGE
	/// Organ slots we can damage
	var/list/organs_to_kill = list(
		ORGAN_SLOT_HEART,
		ORGAN_SLOT_LIVER,
		ORGAN_SLOT_LUNGS,
		ORGAN_SLOT_EYES,
		ORGAN_SLOT_EARS,
		ORGAN_SLOT_STOMACH,
		ORGAN_SLOT_BRAIN
	)
	/// Ref of the caster
	var/mob/living/caster

/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure/on_creation(mob/living/new_owner, success_count, caster)
	src.caster = caster
	return ..()

/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure/tick(seconds_between_ticks)
	if(!can_see(caster, owner, 8) || caster.is_blind())
		to_chat(caster, span_warning("[owner] leaves your view, stopping the effects of the power!"))
		qdel(src)
		return
	owner.adjust_organ_loss(pick(organs_to_kill), rand(5, 15) * seconds_between_ticks)
	return ..()

/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure/on_remove()
	. = ..()
	caster = null

// Penalty applies to all actions
/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure/on_dice_rolled(mob/living/roller, datum/storyteller_roll/roll_datum, atom/target, atom/using_item, bonus, difficulty)
	*difficulty += 2

// LEVEL 5
/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/marionette
	name = "Marionette"

	level = 5
	cooldown_length = 2 MINUTES
	target_type = TARGET_HUMAN
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_TORPORED | DISC_CHECK_SEE
	range = 8
	hostile = TRUE
	violates_masquerade = TRUE
	/// weakref of our controller
	var/datum/weakref/controller

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/marionette/pre_activation_checks(mob/living/carbon/human/target)
	. = ..()
	if(target.possessed)
		to_chat(owner, span_warning("This target is already controlled by someone!"))
		return FALSE
	var/datum/martionatte_controller/our_controller = controller?.resolve()
	if(our_controller)
		to_chat(owner, span_warning("You are already controlling someone! End your current action."))
		return FALSE

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/marionette/activate(mob/living/carbon/human/target)
	. = ..()
	if(.)
		return
	var/datum/martionatte_controller/new_controller = new(owner, target, src)
	// Use same var as dominate 5 to avoid jank
	target.possessed = TRUE
	controller = WEAKREF(new_controller)

/obj/item/path_spellbook/mastery_of_mortal_shell
	name = "mastery of mortal shell"
	icon = 'modular_vcg/modules/paths/icons/paths.dmi'
	icon_state = "mortalshell_spellbook"
	path_type = /datum/discipline/path/mastery_of_mortal_shell
	identified = TRUE
	do_after_time = 1

/obj/item/path_spellbook/mastery_of_mortal_shell/level1
	path_level = 1

/obj/item/path_spellbook/mastery_of_mortal_shell/level2
	path_level = 2

/obj/item/path_spellbook/mastery_of_mortal_shell/level3
	path_level = 3

/obj/item/path_spellbook/mastery_of_mortal_shell/level4
	path_level = 4

/obj/item/path_spellbook/mastery_of_mortal_shell/level5
	path_level = 5
