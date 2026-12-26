// I'd like to expand this to walk to a station/phone if you dont own one.
/datum/bt_node/ai_behavior/human_report_crime
	var/crime_key = BB_WITNESSED_CRIME
	COOLDOWN_DECLARE(call_cooldown)
	/// A cancelled do_after can return during the next call on this leaf.
	var/call_generation = 0

/datum/bt_node/ai_behavior/human_report_crime/finish_action(datum/ai_controller/controller, succeeded)
	call_generation++
	return ..()

/datum/bt_node/ai_behavior/human_report_crime/perform(seconds_per_tick, datum/ai_controller/controller)
	var/async_flags = handle_async()
	if(async_flags)
		return async_flags

	var/datum/crime_report/crime = controller.blackboard[crime_key]
	if(QDELETED(crime) || crime.reported)
		controller.clear_blackboard_key(crime_key)
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED

	if(!COOLDOWN_FINISHED(src, call_cooldown) || HAS_TRAIT(controller.pawn, TRAIT_RESTRAINED))
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED

	return start_async()

/datum/bt_node/ai_behavior/human_report_crime/perform_async(datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	var/list/phones = living_pawn.get_all_contents_type(/obj/item/smartphone)
	if(!length(phones))
		controller.clear_blackboard_key(crime_key)
		finish_async(AI_BEHAVIOR_FAILED)
		return
	var/obj/item/smartphone/phone = phones[1]
	var/this_call = call_generation
	COOLDOWN_START(src, call_cooldown, 5 SECONDS)

	var/datum/crime_report/crime = controller.blackboard[crime_key]
	var/mob/living/criminal = crime.criminal?.resolve()
	var/crime_type = crime.crime_type

	var/clothing_desc
	var/mob/living/carbon/human/attacker = astype(criminal)
	if(attacker && (attacker in oview(DEFAULT_SIGHT_DISTANCE, living_pawn)))
		if(crime_type == CRIME_BATTERY)
			for(var/obj/item/held_item in attacker.get_held_items())
				if(!istype(held_item, /obj/item/gun))
					continue
				crime_type = CRIME_FIREFIGHT
				break

		var/list/worn = list()
		var/list/visible_items = attacker.get_visible_items()
		for(var/obj/item/worn_item in attacker.get_equipped_items())
			if(worn_item in visible_items)
				var/importance = 1
				if(worn_item in list(attacker.head, attacker.wear_suit, attacker.w_uniform))
					importance = 5
				worn[worn_item] = importance

		var/list/seen_items = list()
		var/items_to_spot = rand(1, living_pawn.st_get_stat(STAT_PERCEPTION))
		for(var/i in 1 to items_to_spot)
			if(!length(worn))
				break
			var/obj/item/picked_item = pick_weight(worn)
			worn -= picked_item
			seen_items += picked_item.name
		if(length(seen_items))
			clothing_desc = english_list(seen_items)

	var/mob/living/carbon/human/npc/npc_pawn = astype(living_pawn)
	var/help_phrase = npc_pawn?.socialrole?.get_phrase("help_phrases") || "Help!"
	if(clothing_desc && prob(50))
		help_phrase = "Wearing [clothing_desc]!"
	living_pawn.realistic_say("[pick("Police!", "Hello, police?!")] [help_phrase]")

	var/completed = do_after(living_pawn, rand(4.5 SECONDS, 5.5 SECONDS), cog_icon = 'modular_darkpack/modules/phones/icons/phone.dmi', cog_iconstate = "phone_old_on")
	if(this_call != call_generation || !async_still_valid())
		return
	if(!completed)
		finish_async(AI_BEHAVIOR_FAILED)
		return

	var/can_call = !QDELETED(phone) && living_pawn.contains(phone) && !HAS_TRAIT(living_pawn, TRAIT_RESTRAINED)
	if(!crime.reported && can_call)
		crime.crime_type = crime_type
		if(clothing_desc)
			crime.clothing_desc = clothing_desc
		SEND_SIGNAL(SSdcs, COMSIG_GLOB_REPORT_CRIME, crime)

	if(controller.blackboard[crime_key] == crime)
		controller.clear_blackboard_key(crime_key)
	finish_async(can_call ? AI_BEHAVIOR_SUCCEEDED : AI_BEHAVIOR_FAILED)
