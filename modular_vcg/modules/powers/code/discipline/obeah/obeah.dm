/datum/discipline/obeah
	name = "Obeah"
	desc = {"Use your third eye in healing or protecting needs.
● Sense Vitality: No Roll
●● Anesthetic Touch: Willpower (difficulty 8 if unwilling)
●●● Corpore Sano: Intelligence + Empathy (difficulty 6)
●●●● Peacemaker: No Roll
●●●●● Mens Sana: Intelligence + Empathy (difficulty 8)"}
	id = DISCIPLINE_OBEAH
	icon_state = "obeah"
	clan_restricted = TRUE
	power_type = /datum/discipline_power/obeah

/datum/discipline_power/obeah
	name = "Valeren power name"
	desc = "Valeren power description"

	activate_sound = 'modular_darkpack/modules/powers/sounds/obeah.ogg'

/datum/discipline_power/obeah/sense_vitality
	name = "Sense Vitality"
	desc = "Allows you to determine the vitality of a target."
	level = 1
	check_flags = DISC_CHECK_CAPABLE
	target_type = TARGET_HUMAN | TARGET_SELF
	range = 1
	cooldown_length = 1 TURNS
	duration_length = 1 TURNS
	activate_sound = null
	vitae_cost = 0
	violates_masquerade = FALSE

/datum/discipline_power/obeah/sense_vitality/proc/build_vitality_report(mob/living/target)
	var/list/report = list("Your third eye opens, gazing through [target]'s flesh and bone.")

	var/splat_name = "Mortal"
	if(get_kindred_splat(target))
		splat_name = "Kindred"
	else if(get_ghoul_splat(target))
		splat_name = "Ghoul"
	else if(get_shifter_splat(target))
		splat_name = "Shifter"
	else if(isavatar(target) || isobserver(target))
		splat_name = "Wraith"

	report += "[target] is a [splat_name]."

	var/overall_status
	if(IS_DEAD_OR_FAKING(target))
		overall_status = "They are dead."
	else
		overall_status = "[ceil(target.health / max(target.maxHealth, 1) * 100)]% Vitality."
	report += "Total Health: [overall_status]"
	report += "Total Damage: Brute [ceil(target.get_brute_loss())], burn [ceil(target.get_fire_loss())], toxin [ceil(target.get_tox_loss())], suffocation [ceil(target.get_oxy_loss())], aggravated [ceil(target.get_agg_loss())]."
	report += ""

	if(!iscarbon(target))
		return report

	var/mob/living/carbon/carbon_target = target
	report += "You can sense:"

	for(var/zone in carbon_target.get_all_limbs())
		var/obj/item/bodypart/limb = carbon_target.get_bodypart(zone, include_stumps = TRUE)
		if(!limb || (limb.bodypart_flags & BODYPART_STUMP))
			report += "[capitalize(parse_zone(zone))]: SEVERED."
			continue

		var/zone_report = "[capitalize(parse_zone(zone))]: Brute [ceil(limb.brute_dam)], burn [ceil(limb.burn_dam)], aggravated [ceil(limb.aggravated_dam)]"
		if(zone == BODY_ZONE_CHEST)
			zone_report += ", toxin [ceil(carbon_target.get_tox_loss())], suffocation [ceil(carbon_target.get_oxy_loss())]"
		report += "[zone_report]."

		if(LAZYLEN(limb.wounds))
			for(var/datum/wound/wound as anything in limb.wounds)
				report += "  Physical trauma: [wound.name] ([wound.severity_text()])."

	var/has_damaged_organs = FALSE
	for(var/obj/item/organ/organ as anything in carbon_target.organs)
		if(organ.damage <= 0)
			continue
		if(!has_damaged_organs)
			report += "You focus on their organs:"
			has_damaged_organs = TRUE
		report += "  [capitalize(organ.name)]: [ceil(organ.damage)] damage."

	var/list/mental_conditions = list()
	if(carbon_target.has_quirk(/datum/quirk/insanity))
		mental_conditions += "insanity"
	if(carbon_target.has_quirk(/datum/quirk/darkpack/derangement))
		mental_conditions += "derangement"

	if(length(mental_conditions))
		report += "Mind: [english_list(mental_conditions)] plagues their mind."
	else
		report += "Mind: [target] is of sound mind."

	var/list/datum/disease/diseases = carbon_target.get_static_viruses()
	if(LAZYLEN(diseases))
		var/list/disease_names = list()
		for(var/datum/disease/disease as anything in diseases)
			disease_names += disease.name
		report += "You sense [english_list(disease_names)] within their blood."

	var/blood_percent = round(carbon_target.get_blood_volume(apply_modifiers = TRUE) / BLOOD_VOLUME_NORMAL * 100)
	report += "Blood Level: [blood_percent]%."
	if((get_kindred_splat(target) || get_ghoul_splat(target)) && target.maxbloodpool > 0)
		var/vitae_percent = round(target.bloodpool / target.maxbloodpool * 100)
		report += "Vitae Level: [target.bloodpool]/[target.maxbloodpool] ([vitae_percent]%)."

	return report

/datum/discipline_power/obeah/sense_vitality/activate(mob/living/target)
	. = ..()
	if(!.)
		return FALSE

	var/list/report = build_vitality_report(target)
	to_chat(owner, custom_boxed_message("blue_box", jointext(report, "<br>")), \
		trailing_newline = FALSE, type = MESSAGE_TYPE_INFO)
	return TRUE

/datum/discipline_power/obeah/anesthetic_touch
	name = "Anesthetic Touch"
	desc = "Soothe your patient's pain, or place a mortal into peaceful slumber."
	level = 2
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_FREE_HAND
	target_type = TARGET_LIVING
	range = 1
	cooldown_length = 3 TURNS
	var/sleep_duration_length = 10 TURNS
	var/soothe_duration_length = 1 SCENES
	var/successes = 0
	var/datum/storyteller_roll/anesthetic_touch/touch_roll // these are defined in valeren.dm
	var/datum/storyteller_roll/anesthetic_touch/unwilling/touch_roll_unwilling
	frenzy_usable = FALSE

/datum/discipline_power/obeah/anesthetic_touch/pre_activation_checks(mob/living/target)
	. = ..()
	if(!.)
		return FALSE
	var/datum/storyteller_roll/anesthetic_touch/roll_to_use
	if(target.combat_mode)
		if(!touch_roll_unwilling)
			touch_roll_unwilling = new()
		roll_to_use = touch_roll_unwilling
	else
		if(!touch_roll)
			touch_roll = new()
		roll_to_use = touch_roll
	successes = roll_to_use.st_roll(owner, target)
	if(successes >= 1)
		return TRUE
	else
		return FALSE

/datum/discipline_power/obeah/anesthetic_touch/activate(mob/living/target)
	. = ..()
	if(!.)
		return FALSE
	var/list/choices = list(
		"Soothe Pain" = icon('icons/mob/actions/actions_spells.dmi', "statue"),
		"Put To Sleep" = icon('icons/mob/actions/actions_spells.dmi', "blind"),
	)
	var/chosen_option = show_radial_menu(owner, target, choices, radius = 38, require_near = TRUE)
	switch(chosen_option)
		if("Soothe Pain")
			target.add_movespeed_mod_immunities(type, /datum/movespeed_modifier/damage_slowdown) 
			ADD_TRAIT(target, TRAIT_ANALGESIA, type)
			addtimer(CALLBACK(src, PROC_REF(end_soothe_pain), target), (successes TURNS) + soothe_duration_length)
		if("Put To Sleep")
			if(get_kindred_splat(target))
				to_chat(owner, span_warning("You can't put a Kindred to sleep with this power!"))
				return TRUE
			var/sleep_duration = sleep_duration_length + (successes TURNS)
			target.SetSleeping(sleep_duration)
			new /datum/obeah_sleep_snap_waker(target, sleep_duration)
			target.adjust_blood_pool(1) // restores a BP to the target, but if this gets abused, maybe make this depend on successes
	return TRUE

/datum/obeah_sleep_snap_waker
	var/mob/living/sleeper
	var/list/mob/living/listeners = list()

/datum/obeah_sleep_snap_waker/New(mob/living/new_sleeper, sleep_duration)
	. = ..()
	sleeper = new_sleeper

	for(var/mob/living/snapper in get_hearers_in_view(6, sleeper))
		RegisterSignal(snapper, COMSIG_MOB_EMOTED("snap"), PROC_REF(on_snap))
		listeners += snapper

	addtimer(CALLBACK(src, PROC_REF(expire)), sleep_duration)

/datum/obeah_sleep_snap_waker/proc/on_snap(mob/living/source)
	SIGNAL_HANDLER
	if(!sleeper?.IsSleeping())
		return
	if(!(source in get_hearers_in_view(6, sleeper)))
		return

	sleeper.SetSleeping(0)
	to_chat(sleeper, span_notice("A snap echoes through your mind as you awake."))
	qdel(src)

/datum/obeah_sleep_snap_waker/proc/expire()
	qdel(src)

/datum/obeah_sleep_snap_waker/Destroy()
	for(var/mob/living/snapper in listeners)
		UnregisterSignal(snapper, COMSIG_MOB_EMOTED("snap"))
	listeners.Cut()
	sleeper = null
	return ..()

/datum/discipline_power/obeah/anesthetic_touch/proc/end_soothe_pain(mob/living/target)
	target.remove_movespeed_mod_immunities(type, /datum/movespeed_modifier/damage_slowdown) 
	REMOVE_TRAIT(target, TRAIT_ANALGESIA, type)

/datum/storyteller_roll/corpore_sano
	bumper_text = "corpore sano"
	applicable_stats = list(STAT_INTELLIGENCE, STAT_EMPATHY)
	difficulty = 6
	numerical = TRUE
	roll_output_type = ROLL_FLAG_ROLLER|ROLL_FLAG_TARGET

/datum/discipline_power/obeah/corpore_sano 
	name = "Corpore Sano"
	desc = "Lay hands on your patient and heal their wounds."
	level = 3
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_FREE_HAND | DISC_CHECK_IMMOBILE
	target_type = TARGET_MOB
	range = 1
	vitae_cost = 1
	frenzy_usable = FALSE
	violates_masquerade = TRUE
	cooldown_length = 1 TURNS
	var/channel_finished = FALSE
	var/healing_zone

/datum/discipline_power/obeah/corpore_sano/proc/held_human_limb(mob/living/carbon/carbon_target)
	if(!ishuman(carbon_target))
		return null

	for(var/obj/item/bodypart/limb as anything in owner.get_held_items())
		if(limb.body_zone != healing_zone || limb.limb_id != SPECIES_HUMAN)
			continue
		if(!limb.can_attach_limb(carbon_target))
			continue
		return limb
	return null

/datum/discipline_power/obeah/corpore_sano/proc/has_limb_to_heal_or_reattach(mob/living/carbon/carbon_target)
	var/obj/item/bodypart/current_limb = carbon_target.get_bodypart(healing_zone, include_stumps = TRUE)
	if(current_limb && !(current_limb.bodypart_flags & BODYPART_STUMP))
		return TRUE
	return !!held_human_limb(carbon_target)

/datum/discipline_power/obeah/corpore_sano/spend_resources()
	if(!channel_finished)
		return can_afford()
	return ..()

/datum/discipline_power/obeah/corpore_sano/pre_activation_checks(atom/target)
	. = ..()
	if(!.)
		return FALSE

	var/mob/living/carbon/carbon_target = target
	if(!carbon_target)
		to_chat(owner, span_warning("Corpore Sano can only target creatures with body parts."))
		return FALSE

	healing_zone = check_zone(owner.zone_selected)
	if(!has_limb_to_heal_or_reattach(carbon_target))
		to_chat(owner, span_warning("This area has no body part to heal or compatible limb to attach."))
		return FALSE

	if(!do_after(owner, 1.5 SECONDS, target = target))
		return FALSE

	if(!has_limb_to_heal_or_reattach(carbon_target))
		to_chat(owner, span_warning("This area has no body part to heal or compatible limb to attach."))
		return FALSE

	channel_finished = TRUE
	var/resources_spent = spend_resources()
	channel_finished = FALSE

	if(!resources_spent)
		do_afford_alert()
	return resources_spent

/datum/discipline_power/obeah/corpore_sano/activate(atom/target)
	. = ..()
	if(!.)
		return FALSE

	var/mob/living/carbon/carbon_target = target
	if(!carbon_target)
		return FALSE

	var/obj/item/bodypart/target_limb = carbon_target.get_bodypart(healing_zone, include_stumps = TRUE)
	if(!target_limb || (target_limb.bodypart_flags & BODYPART_STUMP))
		var/obj/item/bodypart/held_limb = held_human_limb(carbon_target)
		if(!held_limb || !held_limb.try_attach_limb(carbon_target))
			to_chat(owner, span_warning("Hold a compatible limb for that missing area."))
			return
		target_limb = held_limb

	var/datum/storyteller_roll/corpore_sano/healing_roll = new()
	var/successes = healing_roll.st_roll(owner, carbon_target)
	var/dots_to_heal = min(8, max(2, successes * 2))
	var/healing_remaining = dots_to_heal TTRPG_DAMAGE

	var/aggravated_to_heal = 0
	if(owner.bloodpool >= 1)
		aggravated_to_heal = min(healing_remaining, target_limb.aggravated_dam)
		if(aggravated_to_heal)
			owner.adjust_blood_pool(-1)
	healing_remaining -= aggravated_to_heal

	var/brute_to_heal = min(healing_remaining, target_limb.brute_dam)
	healing_remaining -= brute_to_heal

	var/burn_to_heal = min(healing_remaining, target_limb.burn_dam)
	target_limb.heal_damage(brute_to_heal, burn_to_heal, aggravated = aggravated_to_heal)

	if(healing_zone == BODY_ZONE_HEAD || healing_zone == BODY_ZONE_CHEST)
		for(var/obj/item/organ/target_organ as anything in target_limb.contents)
			target_organ.apply_organ_damage(-10)

	var/wounds_to_remove = dots_to_heal
	if(LAZYLEN(target_limb.wounds))
		for(var/datum/wound/wound as anything in target_limb.wounds.Copy())
			if(wounds_to_remove <= 0)
				break
			wound.remove_wound()
			wounds_to_remove--

	carbon_target.adjust_blood_volume(dots_to_heal * 2, maximum = BLOOD_VOLUME_NORMAL)

/datum/discipline_power/obeah/peacemaker 
	name = "Peacemaker"
	desc = "Break a Kindred's hunger frenzy with an offering of Vitae."
	level = 4
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE
	target_type = TARGET_HUMAN
	range = 15
	cooldown_length = 1 TURNS
	willpower_cost = 0
	vitae_cost = 0
	violates_masquerade = FALSE
	frenzy_usable = FALSE

/datum/discipline_power/obeah/peacemaker/pre_activation_checks(mob/living/target)
	. = ..()
	if(!.)
		return FALSE
	if(target == owner || !get_kindred_splat(target) || !target.has_status_effect(/datum/status_effect/frenzy/vampire_hunger))
		to_chat(owner, span_warning("[target] is not in a hunger frenzy."))
		return FALSE
	return TRUE

/datum/discipline_power/obeah/peacemaker/activate(atom/target)
	. = ..()
	if(!.)
		return FALSE

	var/mob/living/carbon/human/kindred_target = target
	if(!kindred_target || !kindred_target.has_status_effect(/datum/status_effect/frenzy/vampire_hunger))
		return FALSE

	var/hunger_stat = kindred_target.is_enlightenment() ? STAT_INSTINCT : STAT_SELF_CONTROL
	var/hunger_threshold = 7 - kindred_target.st_get_stat(hunger_stat)
	var/minimum_donation = max(0, CEILING(hunger_threshold - kindred_target.bloodpool, 1))
	var/max_donation = min(
		max(0, FLOOR(owner.bloodpool - 1, 1)),
		max(0, FLOOR(kindred_target.maxbloodpool - kindred_target.bloodpool, 1)),
	)
	if(max_donation < minimum_donation || !max_donation)
		to_chat(owner, span_warning("You need at least [max(1, minimum_donation)] Vitae to sate [kindred_target]'s Beast."))
		return FALSE

	var/donation = tgui_input_number(
		owner,
		"[kindred_target]'s inner beast demands [hunger_threshold] vitae. [minimum_donation] vitae would appease it.",
		"Share Vitae",
		minimum_donation,
		max_donation,
		minimum_donation,
	)
	if(isnull(donation))
		return FALSE
	donation = round(donation)
	if(donation < minimum_donation || donation <= 0)
		return FALSE
	if(QDELETED(owner) || QDELETED(kindred_target) || !IN_GIVEN_RANGE(owner, kindred_target, range))
		to_chat(owner, span_warning("You must remain within range."))
		return FALSE

	if(donation > owner.bloodpool - 1 || donation > kindred_target.maxbloodpool - kindred_target.bloodpool)
		to_chat(owner, span_warning("Available vitae changed before it could be given."))
		return FALSE

	owner.adjust_blood_pool(-donation)
	kindred_target.adjust_blood_pool(donation)
	kindred_target.exit_frenzy_mode()

	owner.visible_message(span_notice("[owner] offers their Vitae, as [kindred_target]'s beast is satiated."))
	to_chat(kindred_target, span_notice("The Beast retreats. You hunger still, but you are yourself once more."))
	to_chat(owner, span_notice("You grant [donation] vitae to [kindred_target]."))

/datum/discipline_power/obeah/mens_sana
	name = "Mens Sana"
	desc = "With this power, the Salubri can heal madness, quieting inner demons and bringing a soul to peace."
	level = 5
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_FREE_HAND | DISC_CHECK_IMMOBILE
	violates_masquerade = TRUE
	cooldown_length = 1 TURNS
	vitae_cost = 2
	target_type = TARGET_HUMAN
	range = 1
	var/datum/storyteller_roll/mens_sana/discipline_roll
	frenzy_usable = FALSE

/datum/storyteller_roll/mens_sana
	bumper_text = "mens sana"
	applicable_stats = list(STAT_INTELLIGENCE, STAT_EMPATHY)
	difficulty = 8
	roll_output_type = ROLL_FLAG_ROLLER|ROLL_FLAG_TARGET

/datum/discipline_power/obeah/mens_sana/activate(atom/target)
	. = ..()
	if(!.)
		return FALSE

	var/mob/living/carbon/carbon_target = target
	if(!carbon_target)
		return

	var/obj/item/organ/brain/target_brain = carbon_target.get_organ_by_type(/obj/item/organ/brain)
	if(!target_brain)
		to_chat(owner, span_warning("[target] has no brain."))
		return

	var/list/gotten_traumas = target_brain.traumas ? target_brain.traumas.Copy() : list()
	if(carbon_target.has_quirk(/datum/quirk/darkpack/derangement))
		gotten_traumas += "Derangement"

	var/chosen_derangement = tgui_input_list(owner, "Choose a trauma to cure", "Traumas", gotten_traumas)
	if(!chosen_derangement)
		to_chat(owner, span_notice("You fail to find any traumas."))
		return

	var/datum/storyteller_roll/mens_sana/discipline_roll = new()
	var/success = discipline_roll.st_roll(owner, target)

	switch(success)
		if(ROLL_BOTCH)
			var/obj/item/organ/brain/owner_brain = owner.get_organ_by_type(/obj/item/organ/brain)
			if(chosen_derangement == "Derangement")
				owner.add_quirk(/datum/quirk/darkpack/derangement)
			else
				owner_brain.gain_trauma_type(chosen_derangement, TRAUMA_RESILIENCE_MAGIC)

			to_chat(owner, span_bolddanger("You fail to alleviate [target]'s [chosen_derangement] as your own brain inherits it!"))

		if(ROLL_FAILURE)
			to_chat(owner, span_danger("You fail to alleviate [target]'s [chosen_derangement]."))

		if(ROLL_SUCCESS)
			if(chosen_derangement == "Derangement")
				carbon_target.remove_quirk(/datum/quirk/darkpack/derangement)
			else
				target_brain.cure_trauma_type(chosen_derangement, TRAUMA_RESILIENCE_MAGIC)

			to_chat(owner, span_notice("You successfully alleviate [target]'s [chosen_derangement]."))
