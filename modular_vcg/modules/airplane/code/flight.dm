GLOBAL_DATUM(airplane_flight, /datum/airplane_flight)
GLOBAL_LIST_EMPTY(airplane_seatbelt_signs)

/// Runs the turbulence of a loaded airplane: warns with the seatbelt signs, then throws everyone who is not buckled.
/datum/airplane_flight
	var/turbulence_interval = 30 MINUTES
	var/warning_time = 1 MINUTES
	var/jolts = 3
	var/jolt_delay = 5 SECONDS
	var/automatic = TRUE
	var/seatbelt_sign = FALSE
	var/turbulence_running = FALSE
	var/next_turbulence_timer

/datum/airplane_flight/New()
	. = ..()
	schedule_turbulence()

/datum/airplane_flight/proc/schedule_turbulence()
	deltimer(next_turbulence_timer)
	next_turbulence_timer = null
	if(!automatic)
		return
	next_turbulence_timer = addtimer(CALLBACK(src, PROC_REF(start_turbulence)), max(turbulence_interval - warning_time, 1 SECONDS), TIMER_STOPPABLE)

/datum/airplane_flight/proc/start_turbulence(warning = warning_time)
	if(turbulence_running)
		return
	deltimer(next_turbulence_timer)
	next_turbulence_timer = null
	turbulence_running = TRUE
	set_seatbelt_sign(TRUE)
	cabin_announce("The captain has turned on the fasten seatbelt sign. We are expecting some turbulence, please return to your seats and fasten your seatbelts.", alert = TRUE)
	addtimer(CALLBACK(src, PROC_REF(jolt), jolts), warning)

/datum/airplane_flight/proc/jolt(remaining)
	for(var/mob/living/passenger as anything in get_passengers())
		shake_camera(passenger, 2 SECONDS, passenger.buckled ? 1 : 3)
		SEND_SOUND(passenger, sound('sound/effects/explosion/explosioncreak1.ogg', volume = 40))
		if(passenger.buckled || !isturf(passenger.loc) || (passenger.movement_type & (FLYING|FLOATING)))
			continue
		to_chat(passenger, span_userdanger("The plane lurches and you are thrown off your feet!"))
		passenger.Knockdown(2 SECONDS)
		passenger.throw_at(get_ranged_target_turf(passenger, pick(GLOB.alldirs), rand(2, 4)), 4, 2)
	if(remaining > 1)
		addtimer(CALLBACK(src, PROC_REF(jolt), remaining - 1), jolt_delay)
	else
		turbulence_sickness()
		addtimer(CALLBACK(src, PROC_REF(end_turbulence)), 30 SECONDS)

/datum/airplane_flight/proc/turbulence_sickness()
	for(var/mob/living/carbon/passenger in get_passengers())
		if(passenger.stat != STABLE || HAS_TRAIT(passenger, TRAIT_NOHUNGER) || !prob(passenger.buckled ? 5 : 25))
			continue
		to_chat(passenger, span_warning("Your stomach lurches along with the plane. You are going to be sick!"))
		addtimer(CALLBACK(src, PROC_REF(be_sick), WEAKREF(passenger)), 4 SECONDS)

/datum/airplane_flight/proc/be_sick(datum/weakref/passenger_ref)
	var/mob/living/carbon/passenger = passenger_ref?.resolve()
	if(QDELETED(passenger) || passenger.stat != STABLE)
		return
	var/obj/item/airsickness_bag/bag = locate() in passenger.held_items
	if(bag && !bag.used)
		bag.catch_vomit(passenger)
		return
	passenger.vomit()

/datum/airplane_flight/proc/end_turbulence()
	turbulence_running = FALSE
	set_seatbelt_sign(FALSE)
	cabin_announce("The captain has turned off the fasten seatbelt sign. You are now free to move about the cabin.")
	schedule_turbulence()

/datum/airplane_flight/proc/set_seatbelt_sign(on)
	seatbelt_sign = on
	for(var/obj/structure/sign/airplane_seatbelt/sign as anything in GLOB.airplane_seatbelt_signs)
		sign.set_lit(on)

/datum/airplane_flight/proc/get_passengers()
	. = list()
	for(var/mob/living/living_mob as anything in GLOB.mob_living_list)
		if(istype(get_area(living_mob), /area/vtm/interior/airplane))
			. += living_mob

/datum/airplane_flight/proc/cabin_announce(message, from_crew = FALSE, alert = FALSE)
	var/list/listeners = list()
	for(var/mob/living/passenger as anything in get_passengers())
		if(passenger.client)
			listeners += passenger
	if(!length(listeners))
		return
	minor_announce(message, from_crew ? "Message from the Cabin Crew" : "Message from the Captain", alert = alert, html_encode = FALSE, players = listeners)

/obj/structure/sign/airplane_seatbelt
	name = "seatbelt sign"
	desc = "When it lights up, you buckle up. Ignoring it is how people learn to fly."
	icon = 'modular_vcg/modules/airplane/icons/airplane_signs.dmi'
	icon_state = "seatbelt_off"
	buildable_sign = FALSE
	light_color = "#ffc040"
	var/lit = FALSE

/obj/structure/sign/airplane_seatbelt/Initialize(mapload)
	. = ..()
	GLOB.airplane_seatbelt_signs += src
	if(GLOB.airplane_flight?.seatbelt_sign)
		set_lit(TRUE)

/obj/structure/sign/airplane_seatbelt/Destroy()
	GLOB.airplane_seatbelt_signs -= src
	return ..()

/obj/structure/sign/airplane_seatbelt/proc/set_lit(on)
	lit = on
	set_light(on ? 1.5 : 0, 0.8)
	update_appearance(UPDATE_ICON_STATE)

/obj/structure/sign/airplane_seatbelt/update_icon_state()
	icon_state = lit ? "seatbelt_on" : "seatbelt_off"
	return ..()

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/sign/airplane_seatbelt, 32)

/obj/structure/airplane_pa
	abstract_type = /obj/structure/airplane_pa
	anchored = TRUE
	/// Announcements from here are signed by the cabin crew instead of the captain
	var/from_crew = TRUE
	/// Whether this one also works the seatbelt sign
	var/controls_seatbelt_sign = FALSE
	COOLDOWN_DECLARE(announce_cooldown)

/obj/structure/airplane_pa/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(.)
		return
	var/datum/airplane_flight/flight = GLOB.airplane_flight
	if(!flight)
		balloon_alert(user, "no dial tone")
		return TRUE
	if(controls_seatbelt_sign)
		var/sign_option = flight.seatbelt_sign ? "Seatbelt sign off" : "Seatbelt sign on"
		var/choice = tgui_alert(user, "What do you want to do?", name, list("Announcement", sign_option))
		if(!choice || QDELETED(src) || !user.can_perform_action(src))
			return TRUE
		if(choice == sign_option)
			flight.set_seatbelt_sign(!flight.seatbelt_sign)
			flight.cabin_announce("The fasten seatbelt sign is now [flight.seatbelt_sign ? "on" : "off"].", from_crew)
			user.log_message("turned the airplane seatbelt sign [flight.seatbelt_sign ? "on" : "off"].", LOG_GAME)
			return TRUE
	if(!COOLDOWN_FINISHED(src, announce_cooldown))
		balloon_alert(user, "line is busy")
		return TRUE
	var/message = tgui_input_text(user, "What do you announce to the cabin?", name, max_length = MAX_MESSAGE_LEN)
	if(!message || QDELETED(src) || !user.can_perform_action(src) || !COOLDOWN_FINISHED(src, announce_cooldown))
		return TRUE
	COOLDOWN_START(src, announce_cooldown, 10 SECONDS)
	user.log_talk(message, LOG_SAY, tag = "cabin announcement")
	flight.cabin_announce(message, from_crew)
	return TRUE

/obj/structure/airplane_pa/handset
	name = "cabin handset"
	desc = "The crew phone for the public address system. It is sticky with coffee and hand cream."
	icon = 'modular_vcg/modules/airplane/icons/airplane_signs.dmi'
	icon_state = "handset"
	layer = SIGN_LAYER

MAPPING_DIRECTIONAL_HELPERS(/obj/structure/airplane_pa/handset, 32)

/obj/structure/airplane_pa/flight_controls
	name = "flight controls"
	desc = "Screens, dials and switches. The autopilot is doing the actual flying, but the captain's microphone and the seatbelt sign switch are in here somewhere."
	icon = 'modular_vcg/modules/airplane/icons/airplane_cockpit.dmi'
	icon_state = "inst_pfd"
	layer = TABLE_LAYER + 0.01
	light_range = 1.3
	light_power = 0.5
	light_color = "#8fb4ff"
	from_crew = FALSE
	controls_seatbelt_sign = TRUE
	/// Strip drawn on the rest of the desk when the desk carries on to the south
	var/lower_state = "inst_lower_switches"

/obj/structure/airplane_pa/flight_controls/Initialize(mapload)
	. = ..()
	return INITIALIZE_HINT_LATELOAD

/obj/structure/airplane_pa/flight_controls/LateInitialize()
	update_appearance(UPDATE_OVERLAYS)

/obj/structure/airplane_pa/flight_controls/update_overlays()
	. = ..()
	if(locate(/obj/structure/table) in get_step(src, SOUTH))
		. += mutable_appearance(icon, lower_state, layer)

/obj/structure/airplane_pa/flight_controls/navigation
	icon_state = "inst_nd"
	lower_state = "inst_lower_knobs"

/obj/structure/airplane_pa/flight_controls/engines
	icon_state = "inst_eicas"

/obj/structure/airplane_pa/flight_controls/autopilot
	icon_state = "inst_mcp"
	lower_state = "inst_lower_knobs"
	light_range = 0

/obj/structure/airplane_pa/flight_controls/throttle
	icon_state = "inst_throttle"
	light_range = 0

/obj/structure/airplane_pa/flight_controls/fms
	icon_state = "inst_cdu"
	lower_state = "inst_lower_knobs"

/obj/structure/airplane_pa/flight_controls/radio
	icon_state = "inst_radio"
	light_range = 0

ADMIN_VERB(airplane_turbulence, R_ADMIN, "Airplane Turbulence", "Trigger turbulence on the airplane or change how often it happens.", ADMIN_CATEGORY_EVENTS)
	var/datum/airplane_flight/flight = GLOB.airplane_flight
	if(!flight)
		to_chat(user, span_warning("No airplane is loaded. Load it with Load/Jump Lazy Template first."))
		return
	var/toggle_option = flight.automatic ? "Stop automatic turbulence" : "Start automatic turbulence"
	var/choice = tgui_input_list(user, "Turbulence every [DisplayTimeText(flight.turbulence_interval)], automatic: [flight.automatic ? "yes" : "no"].", "Airplane Turbulence", list("Turbulence now", "Change interval", toggle_option))
	if(!choice || QDELETED(flight))
		return
	switch(choice)
		if("Turbulence now")
			if(flight.turbulence_running)
				to_chat(user, span_warning("Turbulence is already happening."))
				return
			flight.start_turbulence(10 SECONDS)
		if("Change interval")
			var/minutes = tgui_input_number(user, "Minutes between turbulence", "Airplane Turbulence", flight.turbulence_interval / (1 MINUTES), 120, 2)
			if(!minutes || QDELETED(flight))
				return
			flight.turbulence_interval = minutes MINUTES
			if(!flight.turbulence_running)
				flight.schedule_turbulence()
		if("Stop automatic turbulence", "Start automatic turbulence")
			flight.automatic = !flight.automatic
			if(!flight.turbulence_running)
				flight.schedule_turbulence()
	log_admin("[key_name(user)] used Airplane Turbulence: [choice]")
	message_admins("[key_name_admin(user)] used Airplane Turbulence: [choice]")
