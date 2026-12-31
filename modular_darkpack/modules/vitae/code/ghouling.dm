/mob/living/carbon/human/proc/prompt_permanent_ghouling()
	var/response = tgui_alert(src, "Do you wish to keep being a ghoul on your save slot? This is a permanent choice, and you can't go back!", "Ghouling", list("Yes", "No"))
	if(response == "Yes")
		write_preference_midround(/datum/preference/choiced/splats, SPLAT_GHOUL)
		to_chat(src, span_danger("You have chosen to permanently become a ghoul!"))


/mob/living/carbon/human/proc/ghoulificate(mob/living/carbon/human/owner)
	if(!make_ghoul(owner))
		return
	SEND_SIGNAL(src, COMSIG_ALL_MASQUERADE_REINFORCE)
	if(!mind)
		return
	if(get_ghoul_splat(src) && !mind.round_stats?[ROUND_STAT_GHOULED])
		mind.set_round_stat(ROUND_STAT_GHOULED, owner?.get_clan()?.name || "Kindred")
	send_ghoul_vitae_consumption_message(owner)

/mob/living/carbon/human/proc/attempt_fera_ghoul(mob/living/carbon/human/owner, reac_volume)
	var/datum/splat/werewolf/shifter/shifter_splat = get_shifter_splat(src) //here be Abominations
	var/datum/storyteller_roll/abomination_attempt/roll_datum = new()
	var/roll_result = roll_datum.st_roll(owner, src, shifter_splat.gnosis)
	switch(roll_result)
		if(ROLL_BOTCH)
			to_chat(owner, span_danger("Something terrible is happening."))
			to_chat(src, span_userdanger("Gaia has forsaken you."))
			message_admins("[ADMIN_LOOKUPFLW(owner)] has turned [ADMIN_LOOKUPFLW(src)] into an Abomination ghoul.")
			log_game("[key_name(owner)] has turned [key_name(src)] into an Abomination ghoul.")
			ghoulificate(owner)
			ADD_TRAIT(src, TRAIT_WYRMTAINTED_SPRITE, TRAIT_WYRMTAINTED_SPRITE)
			notify_ghosts(
				"[src.real_name] has been turned into an abomination!",
				source = src,
				header = "Abomination!",
				notify_flags = NOTIFY_CATEGORY_NOFLASH,
				)
			return
		if(ROLL_FAILURE)
			to_chat(src, span_warning("You feel your throat start to itch."))	//Fera are allergic to vitae.
			add_mood_event("allergic_food", /datum/mood_event/allergic_food)
			reagents.add_reagent(/datum/reagent/toxin/histamine, reac_volume)
			return
		if(ROLL_SUCCESS)
			to_chat(src, span_warning("You feel your throat start to itch."))	//Fera are allergic to vitae.
			add_mood_event("allergic_food", /datum/mood_event/allergic_food)
			reagents.add_reagent(/datum/reagent/toxin/histamine, reac_volume * 0.5)
			return

/mob/living/carbon/human/proc/send_ghoul_vitae_consumption_message(mob/living/carbon/human/owner)
	if(HAS_TRAIT(src, TRAIT_UNBONDABLE) || !owner || HAS_TRAIT(src, TRAIT_MERIT_UNTAMABLE))
		to_chat(src, span_warning("Precious vitae enters your mouth, an addictive drug. You feel no loyalty, though, to the source; only the substance."))
		return TRUE
	var/mob/living/master = mind.enslaved_to?.resolve()
	if(master != owner)
		mind.enslave_mind_to_creator(owner)
		apply_status_effect(/datum/status_effect/blood_bond, owner)
		to_chat(src, span_userdanger("From the first sip from the first night, you shall idolize or hate from whom you've drank deep. From the second sip upon the second night, you shall likewise hold onto their words and seek to curry their favor. Upon the third night and third drink, you are utterly theirs. Acts of defiant will are possible, but they are fleeting."))
		return TRUE


