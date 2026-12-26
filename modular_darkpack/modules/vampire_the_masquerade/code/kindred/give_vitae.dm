/datum/action/cooldown/mob_cooldown/give_vitae
	name = "Give Vitae"
	desc = "Give your vitae to someone, make the Blood Bond."
	button_icon_state = "vitae"
	check_flags = AB_CHECK_HANDS_BLOCKED | AB_CHECK_CONSCIOUS | AB_CHECK_INCAPACITATED
	button_icon = 'modular_darkpack/modules/vampire_the_masquerade/icons/vitae.dmi'
	button_icon_state = "vitae"
	background_icon = 'modular_darkpack/master_files/icons/mob/actions/backgrounds.dmi'
	background_icon_state = "bg_discipline"
	ranged_mousepointer = 'modular_darkpack/modules/deprecated/icons/effects/mouse_pointers/discipline.dmi'
	cooldown_time = 10 SECONDS
	vampiric = TRUE

	// How long do we take giving blood?
	var/charge_duration = 10 SECONDS

/datum/action/cooldown/mob_cooldown/give_vitae/Activate(mob/living/carbon/human/target)
	if(!IN_GIVEN_RANGE(owner, target, 1))
		owner.balloon_alert(owner, "too far!")
		return FALSE
	if(!target.reagents)
		return FALSE
	if(target == owner)
		return FALSE

	var/list/options = list("Feed Blood")
	if(CONFIG_GET(number/discipline_teaching) != DISCIPLINE_TEACHING_DISABLED)
		options += "Teach Discipline"
	options += "Cancel"

	var/choice = tgui_alert(owner, "", "Give Vitae", options)
	if(QDELETED(owner) || QDELETED(target))
		return FALSE
	if(!choice || choice == "Cancel")
		return FALSE
	if(!IN_GIVEN_RANGE(owner, target, 1))
		owner.balloon_alert(owner, "too far!")
		return FALSE

	if(choice == "Teach Discipline")
		return teach_discipline(target)

	StartCooldown()
	unset_click_ability(owner, refund_cooldown = FALSE)
	owner.visible_message(
		span_danger("[owner] starts pouring blood into \the [target][ismob(target) ? "'s mouth" : null]!"),
		span_info("You start pouring blood into \the [target][ismob(target) ? "'s mouth" : null]."))
	if(!do_after(owner, delay = charge_duration, target = target, cog_icon = 'modular_darkpack/modules/vampire_the_masquerade/icons/vitae.dmi', cog_iconstate = "vitae"))
		return FALSE

	var/mob/living/carbon/vamp = owner
	if(vamp.bloodpool <= 1)
		to_chat(vamp, span_danger("You don't have enough vitae!"))
		return FALSE

	owner.visible_message(
		span_danger("[owner] finishes pouring blood into \the [target][ismob(target) ? "'s mouth" : null]!"),
		span_info("You finish pouring blood into \the [target][ismob(target) ? "'s mouth" : null]."))
	owner.log_message("poured their vitae into [key_name(target)].", LOG_GAME)
	message_admins("[ADMIN_LOOKUPFLW(vamp)] poured their vitae into [ADMIN_LOOKUPFLW(target)].")
	vamp.adjust_blood_pool(-1)
	target.reagents.add_reagent(/datum/reagent/blood/vitae, 100, list("donor" = WEAKREF(owner)))
	target.reagents.expose(target, INGEST, 1, FALSE)
	return TRUE

/datum/action/cooldown/mob_cooldown/give_vitae/proc/teach_discipline(mob/living/carbon/human/student)
	var/datum/splat/vampire/sire = get_splat_with_discipline(owner)
	if(!sire)
		return FALSE

	if(CONFIG_GET(number/discipline_teaching) == DISCIPLINE_TEACHING_DISABLED)
		owner.balloon_alert(owner, "discipline teaching is disabled!")
		return FALSE

	var/list/discipline_entries = list()
	var/list/disc_type = list()
	var/list/seen_types = list()
	for(var/datum/action/discipline/action as anything in sire.powers)
		var/datum/discipline/disc = action.discipline
		if(!disc?.selectable)
			continue
		if(ispath(disc.type, /datum/discipline/path))
			continue
		if(disc.type in seen_types)
			continue
		if(!can_teach_discipline(owner, disc.type))
			continue
		seen_types += disc.type // prevent duplicates
		discipline_entries += "[disc.name]"
		disc_type["[disc.name]"] = disc.type

	if(!length(discipline_entries))
		return FALSE

	if(!student || IS_UNCONSCIOUS_OR_CRIT(student))
		owner.balloon_alert(owner,"they must be conscious!")
		return FALSE

	var/chosen = tgui_input_list(owner, "Select a discipline to teach to [student]", "Teach Discipline", discipline_entries)
	if(!chosen || QDELETED(owner) || QDELETED(student))
		return FALSE

	if(!IN_GIVEN_RANGE(owner, student, 1)) // they moved away
		owner.balloon_alert(owner,"too far!")
		return FALSE
		//Crimson Edit Rare disc teaching stopper
	var/discipline_type = disc_type[chosen]
	if(!can_teach_raredisc(discipline_type))
		to_chat(owner, span_warning("This discipline is unable to be taught."))
		return FALSE
		//Crimson Edit Rare disc teaching stopper
	StartCooldown()
	unset_click_ability(owner, refund_cooldown = FALSE)
	owner.visible_message(
		span_danger("[owner] starts pouring blood into [student]'s mouth!"),
		span_info("You start pouring blood into [student]'s mouth."))
	if(!do_after(owner, delay = 1 MINUTES, target = student, cog_icon = 'modular_darkpack/modules/vampire_the_masquerade/icons/vitae.dmi', cog_iconstate = "vitae"))
		return FALSE
	if(IS_UNCONSCIOUS_OR_CRIT(student))
		return FALSE

	var/mob/living/carbon/vamp = owner
	if(vamp.bloodpool <= 1)
		to_chat(vamp, span_danger("You don't have enough vitae!"))
		return FALSE
	vamp.adjust_blood_pool(-1)
	student.reagents.add_reagent(/datum/reagent/blood/vitae, 100, list("donor" = WEAKREF(owner)))
	student.reagents.expose(student, INGEST, 1, FALSE)

	//var/discipline_type = disc_type[chosen] CRIMSON EDIT MOVED UP HIGHER
	var/fail_to_save_reason = student.cant_save_midround_reason()
	if(discipline_type)
		var/datum/splat/vampire/student_splat = student ? get_splat_with_discipline(student) : null
		if(student_splat && !student_splat.get_power(discipline_type))
			var/list/validation = validate_mob_sheet(student, discipline_type)
			if(validation && !validation["valid"])
				owner.balloon_alert(owner, "unable to teach them anything!")
				var/violations = ""
				for(var/violation in validation["violations"])
					violations += violation
				to_chat(owner, span_warning("[student] is unable to learn [chosen]."))
				message_admins("[ADMIN_LOOKUPFLW(owner)] tried to teach [chosen] to [ADMIN_LOOKUPFLW(student)], but doing so would've made [key_name(student)]'s sheet invalid due to the following: [violations]")
				return FALSE
			if(student.client?.prefs && !fail_to_save_reason)
				student.client.prefs.discipline_levels["[discipline_type]"] = 0
				student.client.prefs.save_character()

	owner.log_message("taught [chosen] to [key_name(student)]. Pref save info: [fail_to_save_reason || "can save"]", LOG_STATS)
	message_admins("[ADMIN_LOOKUPFLW(owner)] taught [chosen] to [ADMIN_LOOKUPFLW(student)]. Pref save info: [fail_to_save_reason || "can save"]")
	return TRUE

// darkpack_config_entries.dm & darkpack_config.txt for server settings regarding discipline teaching permissions
/proc/can_teach_discipline(mob/living/teacher, discipline_type)
	switch(CONFIG_GET(number/discipline_teaching))
		if(DISCIPLINE_TEACHING_FULL)
			return TRUE
		if(DISCIPLINE_TEACHING_RARES_DISABLED)
			return !(discipline_type in GLOB.rare_discipline_types)
		if(DISCIPLINE_TEACHING_IN_CLANS_ONLY)
			var/datum/subsplat/vampire_clan/clan = teacher.get_clan()
			return clan && (discipline_type in clan.clan_disciplines)
		if(DISCIPLINE_TEACHING_DISABLED)
			return FALSE
	return FALSE

//CRIMSON EDIT IF YOU WANT A DISCIPLINE TO NOT BE SHARED INCLUDE IT IN THE FOLLOWING STATEMENT THIS IS TO PREVENT CERTAIN DISCS FROM SHARING
/datum/action/cooldown/mob_cooldown/give_vitae/proc/can_teach_raredisc(discipline_type)
	if(ispath(discipline_type, /datum/discipline/thaumaturgy) || ispath(discipline_type, /datum/discipline/daimonion) || ispath(discipline_type, /datum/discipline/necromancy) || ispath(discipline_type, /datum/discipline/obtenebration) || ispath(discipline_type, /datum/discipline/thanatosis)|| ispath(discipline_type, /datum/discipline/obeah) || ispath(discipline_type, /datum/discipline/quietus) || ispath(discipline_type, /datum/discipline/temporis) || ispath(discipline_type, /datum/discipline/visceratika) || ispath(discipline_type, /datum/discipline/valeren) || ispath(discipline_type, /datum/discipline/serpentis) || ispath(discipline_type, /datum/discipline/dementation) || ispath(discipline_type, /datum/discipline/mytherceria) || ispath(discipline_type, /datum/discipline/melpominee))
		return FALSE
	else
		return TRUE

