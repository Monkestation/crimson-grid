/mob/living/carbon/human/npc
	faction = list(FACTION_NEUTRAL)
	ai_controller = /datum/ai_controller/npc
	move_intent = MOVE_INTENT_WALK

	// NPC humans get the area of effect, player humans dont.
	violation_aoe = TRUE

	/// Used to hold a bunch of global lists for stuff like speech
	var/datum/socialrole/socialrole
	/// Default path to use for social role
	var/datum/socialrole/socialrole_type

	// Either they dont care to report vioaltions or are activly supressing them.
	var/supernatural_knower = FALSE

	var/standing_still = FALSE

	// CRIMSON EDIT ADDITION START - drug dealing
	var/talk_finish_timer
	COOLDOWN_DECLARE(drug_line_cooldown)
	COOLDOWN_DECLARE(drug_purchase_reset)
	var/drug_price = 0
	var/drug_purchase_limit = 3 // so you can't just keep an NPC next to a weed farm
	var/drug_purchases = 0
	var/drug_purchase_reset_time = 10 MINUTES // how long until the purchase limit resets
	var/datum/storyteller_roll/npc_drug_sale/drug_sell_roll
	var/static/list/npc_buyable_categories = list(
		"weed",
	)
	// CRIMSON EDIT ADDITION END - drug dealing

/mob/living/carbon/human/npc/Initialize(mapload)
	. = ..()
	GLOB.human_npc_list += src
	GLOB.alive_human_npc_list += src

	var/using_role = get_socialrole_type()
	if(ispath(using_role))
		assign_socialrole(using_role)

	AddElement(/datum/element/ai_retaliate)

	if(!supernatural_knower)
		// all npcs are masquerade violators by default so flip it to true
		toggle_masquerade_sensitivity(TRUE)

	if(standing_still)
		ai_controller?.set_blackboard_key(BB_CURRENT_HOME, get_turf(src))

	// Why is this here.
	var/datum/preference/preference = GLOB.preference_entries[/datum/preference/choiced/country_of_origin]
	preference.apply_to_human(src, preference.create_informed_default_value())
	switch(dna.country_of_origin)
		if("United States")
			preference = GLOB.preference_entries[/datum/preference/choiced/state_of_origin]
			preference.apply_to_human(src, preference.create_informed_default_value())
		if("Canada")
			preference = GLOB.preference_entries[/datum/preference/choiced/province_of_origin]
			preference.apply_to_human(src, preference.create_informed_default_value())
		if("United Kingdom")
			preference = GLOB.preference_entries[/datum/preference/choiced/nation_of_origin]
			preference.apply_to_human(src, preference.create_informed_default_value())


/mob/living/carbon/human/npc/Destroy()
	. = ..()
	GLOB.human_npc_list -= src
	GLOB.alive_human_npc_list -= src

/mob/living/carbon/human/npc/revive(full_heal_flags, excess_healing, force_grab_ghost)
	. = ..()
	if(. && stat != DEAD && !QDELETED(src))
		ai_controller?.clear_blackboard_key(BB_LAST_ATTACKER)
		GLOB.alive_human_npc_list |= src

/mob/living/carbon/human/npc/death(gibbed)
	. = ..()
	GLOB.alive_human_npc_list -= src
