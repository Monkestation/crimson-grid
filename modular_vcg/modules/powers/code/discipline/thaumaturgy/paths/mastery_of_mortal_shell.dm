/**
 * Mastery of the Mortal Shell
 *
 * Thaumaturgy path focused on debuffs
 * Powers last number of turns equal to amount of successes
 * Target can only be under effect of one power at a time
 *
 */
/datum/discipline/path/mastery_of_mortal_shell
	name = "Mastery of the Mortal Shell"
	desc = "A path of Thaumaturgy that allows user to control body and muscles of beings."
	icon_state = "mortalshell"
	icon = 'modular_vcg/modules/paths/icons/paths.dmi'
	power_type = /datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell
	name = "Mastery of the Mortal Shell Power Name"
	desc = "Mastery of the Mortal Shell Power Description"
	effect_sound = 'modular_darkpack/modules/powers/sounds/vicissitude.ogg'

/datum/status_effect/mastery_of_mortal_shell
	id = "mastery_of_mortal_shell"
	status_type = STATUS_EFFECT_REFRESH
	alert_type = null

/datum/status_effect/mastery_of_mortal_shell/on_creation(mob/living/new_owner, success_count)
	. = ..()
	for(var/datum/status_effect/mastery_of_mortal_shell/old_status in new_owner.status_effects)
		if(old_status.id != id)
			qdel(old_status)

	if(success_count)
		// Let's not make it last forever
		duration = success_count * 1 TURNS

/datum/status_effect/mastery_of_mortal_shell/refresh(effect, success_count)
	duration = duration + (success_count * 1 TURNS)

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

	grouped_powers = list(
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/two,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/three,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/four
	)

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
	hostile = FALSE
	violates_masquerade = FALSE

	grouped_powers = list(
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/one,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/three,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/four
	)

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
	desc = "Seizure causes body to erupt into a fit of convulsions. Pain caused by the power drives victim to incapacitation. \
		Victims suffer +2 difficulty to all physical actions and one point of bashing damage every turn. "
	level = 3
	cooldown_length = 3 TURNS
	target_type = TARGET_LIVING
	check_flags = DISC_CHECK_FREE_HAND | DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_TORPORED
	range = 1
	hostile = FALSE
	violates_masquerade = FALSE

	grouped_powers = list(
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/one,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/two,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/four
	)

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
	owner.Knockdown(10 SECONDS)
	owner.Paralyze(3 SECONDS)
	owner.set_jitter_if_lower(5 SECONDS)
	owner.set_stutter_if_lower(10 SECONDS)

	owner.visible_message(span_warning("[owner]'s body violently convulses!"),
						span_danger("Pain overwhelms you as muscles around your body tighten uncontrollably!"))

/datum/status_effect/mastery_of_mortal_shell/seizure/tick(seconds_between_ticks)
	if(SPT_PROB(35, seconds_between_ticks))
		owner.Paralyze(3 SECONDS)
		owner.set_jitter_if_lower(5 SECONDS)
		if(COOLDOWN_FINISHED(src, emote_cooldown))
			owner.emote("twitch")
			COOLDOWN_START(src, emote_cooldown, 3 SECONDS)

	// It's stated that mortals can chocke to their deaths when under effects of seizure
	if(SPT_PROB(40, seconds_between_ticks))
		owner.adjust_oxy_loss(20)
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
	desc = "Successful activation grants effect similar to Seizure, except that damage is lethal due to mass tissue and organ failire. \
		Victim suffers +2 difficulty penalty to all actions. Caster must keep visual contact with the target to maintain the effect."
	level = 4
	cooldown_length = 3 TURNS
	target_type = TARGET_LIVING
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_TORPORED | DISC_CHECK_SEE
	range = 8
	hostile = FALSE
	violates_masquerade = FALSE // Looks more like a stroke or a heart attack - Rites of Blood p. 139

	grouped_powers = list(
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/one,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/two,
		/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/three
	)

/datum/discipline_power/thaumaturgy/path/mastery_of_mortal_shell/four/activate(atom/target)
	. = ..()
	if(.)
		return
	var/mob/living/living_target = target
	living_target.apply_status_effect(/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure, success_count, owner)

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
		ORGAN_SLOT_STOMACH,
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
	owner.adjust_organ_loss(pick(organs_to_kill), rand(15, 35) * seconds_between_ticks)
	return ..()

/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure/on_remove()
	. = ..()
	caster = null

// Penalty applies to all actions
/datum/status_effect/mastery_of_mortal_shell/seizure/body_failure/on_dice_rolled(mob/living/roller, datum/storyteller_roll/roll_datum, atom/target, atom/using_item, bonus, difficulty)
	*difficulty += 2

// TODO: Implement level 5 in a way that's balanced and not janky
