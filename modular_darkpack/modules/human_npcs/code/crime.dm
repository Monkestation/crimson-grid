/mob/living/carbon/human/npc/proc/witness_crime(datum/crime_report/report)
	if(!has_npc_controller(src))
		return

	var/mob/living/criminal = report.criminal?.resolve()
	var/mob/living/victim = report.victim?.resolve()

	var/ai_responsibility = ai_controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY)
	var/should_report = ai_responsibility > NPC_RESPONSIBILITY_CRIMINAL
	if(should_report && ai_responsibility <= 90)
		var/chance_to_report = ai_responsibility
		if(victim == src)
			chance_to_report *= 2

		should_report = prob(chance_to_report) && (!criminal || ai_controller.get_npc_reputation(criminal) < NPC_REPUTATION_LEVEL_GREAT)

	if(criminal)
		if(victim == src)
			ai_controller.change_npc_reputation(criminal, -10)
		else if(should_report)
			ai_controller.change_npc_reputation(criminal, -5)

	if(should_report)
		// Deletion signals would retain shared, reference-counted reports.
		ai_controller.set_blackboard_key(BB_WITNESSED_CRIME, report, track_datum = FALSE)

/proc/alert_crime_bystanders(crime_type, mob/living/victim, mob/living/criminal, search_range = DEFAULT_SIGHT_DISTANCE)
	var/turf/location = get_turf(victim) || get_turf(criminal)
	if(!location)
		return
	if(crime_type == CRIME_GUNSHOTS && isliving(criminal))
		if(!COOLDOWN_FINISHED(criminal, gunshot_report_cooldown))
			return
		COOLDOWN_START(criminal, gunshot_report_cooldown, 1 SECONDS)
	var/datum/crime_report/crime
	var/mob/living/carbon/human/npc/npc_victim = astype(victim)
	if(npc_victim && npc_victim != criminal && npc_victim.stat != DEAD)
		crime = new(crime_type, location, criminal, victim)
		npc_victim.witness_crime(crime)
	for(var/mob/living/carbon/human/npc/nearby_npc in oviewers(search_range, victim || criminal))
		if(nearby_npc == criminal || nearby_npc == victim || nearby_npc.stat == DEAD)
			continue
		if(!crime)
			crime = new(crime_type, location, criminal, victim)
		nearby_npc.witness_crime(crime)


/datum/crime_report
	var/crime_type
	var/datum/weakref/crime_location
	var/datum/weakref/criminal
	var/datum/weakref/victim
	var/creation_time
	/// If an NPC reports this, what clothing they saw.
	var/clothing_desc

	var/reported = FALSE

/datum/crime_report/New(crime_type, crime_location, criminal, victim)
	. = ..()
	src.crime_type = crime_type
	src.crime_location = WEAKREF(crime_location)
	src.criminal = WEAKREF(criminal)
	src.victim = WEAKREF(victim)

	creation_time = world.time

/datum/crime_report/proc/expire_gps()
	crime_location = null

/datum/crime_report/Topic(href, href_list)
	if(href_list["navigate_to"])
		if(!reported || href_list["navigate_to"] != "[creation_time]")
			return
		var/mob/living/carbon/human/clicker = astype(usr)
		if(!clicker)
			return
		if(HAS_TRAIT(clicker, TRAIT_INCAPACITATED))
			return
		if(!length(clicker.get_all_contents_type(/obj/item/radio/headset/darkpack/police)))
			to_chat(clicker, span_notice("You need a police radio!"))
			return
		var/turf/tracking_location = crime_location?.resolve()
		if(!tracking_location)
			return
		clicker.create_navigation_line(tracking_location)
	return ..()


/obj/item/proc/is_scary_weapon()
	if(item_flags & NEEDS_PERMIT)
		return TRUE
	if(masquerade_violating)
		return TRUE
	return FALSE

/obj/item/gun/ballistic/is_scary_weapon()
	// we check for a serial number so NPCs dont freak out over donksoft foam guns
	return !!serial_type
