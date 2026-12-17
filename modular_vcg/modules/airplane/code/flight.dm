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
	cabin_announce("The captain has turned on the fasten seatbelt sign. We are expecting some turbulence, please return to your seats and fasten your seatbelts.")
	addtimer(CALLBACK(src, PROC_REF(jolt), jolts), warning)

/datum/airplane_flight/proc/jolt(remaining)
	for(var/mob/living/passenger as anything in get_passengers())
		shake_camera(passenger, 2 SECONDS, 3)
		SEND_SOUND(passenger, sound('sound/effects/explosion/explosioncreak1.ogg', volume = 40))
		if(passenger.buckled || !isturf(passenger.loc) || (passenger.movement_type & (FLYING|FLOATING)))
			continue
		to_chat(passenger, span_userdanger("The plane lurches and you are thrown off your feet!"))
		passenger.Knockdown(2 SECONDS)
		passenger.throw_at(get_ranged_target_turf(passenger, pick(GLOB.alldirs), rand(2, 4)), 4, 2)
	if(remaining > 1)
		addtimer(CALLBACK(src, PROC_REF(jolt), remaining - 1), jolt_delay)
	else
		addtimer(CALLBACK(src, PROC_REF(end_turbulence)), 30 SECONDS)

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

/datum/airplane_flight/proc/cabin_announce(message)
	for(var/mob/living/passenger as anything in get_passengers())
		if(!passenger.client)
			continue
		SEND_SOUND(passenger, sound('sound/machines/chime.ogg'))
		to_chat(passenger, span_boldnotice("Cabin announcement: [message]"))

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
