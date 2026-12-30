SUBSYSTEM_DEF(city_time)
	name = "City Time"
	wait = 5 SECONDS
	priority = FIRE_PRIORITY_DEFAULT

	var/first_warning = FALSE
	var/second_warning = FALSE
	var/time_till_daytime = 5.5 HOURS
	var/daytime_started = FALSE

	var/time_till_roundend = 6.5 HOURS
	var/roundend_started = FALSE
	/// if the night has been extended by a vote
	var/night_extended = FALSE

	var/last_xp_drop = 0
	/// Time between xp drops in INGAME time
	var/time_between_xp_drops = 1 HOURS

	/// If the light color is currently shifting. Stops another transition from starting.
	var/shifting_colors = FALSE

	// CRIMSON EDIT ADD START
	/// Total real time the round has been extended by, shown in the stat panel.
	var/total_extension = 0
	// CRIMSON EDIT ADD END

/datum/controller/subsystem/city_time/Initialize(start_timeofday)
	time_till_daytime = CONFIG_GET(number/time_till_day)
	time_till_roundend = CONFIG_GET(number/time_till_roundend)
	RegisterSignal(SSdcs, COMSIG_GLOB_WORLD_TOPIC_STATUS, PROC_REF(on_world_status))
	return SS_INIT_SUCCESS

/datum/controller/subsystem/city_time/fire()
	var/time_passed = city_time_passed()

	if(time_passed > time_till_daytime - 30 MINUTES && !first_warning && !shifting_colors)
		first_warning = TRUE
		shifting_colors = TRUE
		transition_light("#584d88", end_power = 0.45) // CRIMSON EDIT CHANGE - CITY_TIME - this purple is darker than moonlight, so it needs more power to not dim the map - ORIGINAL: transition_light("#584d88")
		to_chat(world, span_ghostalert("The night is ending..."))
		if(CONFIG_GET(number/night_extension_voting) == EXTEND_NIGHT_TIME)
			INVOKE_ASYNC(SSvote, TYPE_PROC_REF(/datum/controller/subsystem/vote, initiate_vote), /datum/vote/extend_night, vote_initiator_name = "Extend Night", forced = TRUE)

	if(time_passed > time_till_daytime - 15 MINUTES && !second_warning && !shifting_colors)
		second_warning = TRUE
		shifting_colors = TRUE
		transition_light("#dd80b0", end_power = 0.4) // CRIMSON EDIT CHANGE - CITY_TIME - ORIGINAL: transition_light("#dd80b0")
		to_chat(world, span_ghostalert("First rays of the sun illuminate the sky..."))

	if(time_passed > time_till_daytime && !daytime_started && !shifting_colors)
		daytime_started = TRUE
		shifting_colors = TRUE
		transition_light("#faeacb", 1, 0.75)
		to_chat(world, span_ghostalert("THE NIGHT IS OVER."))
		// Close enough to round end.
		INVOKE_ASYNC(SSticker, TYPE_PROC_REF(/datum/controller/subsystem/ticker, poll_hearts))
		INVOKE_ASYNC(SSvote, TYPE_PROC_REF(/datum/controller/subsystem/vote, initiate_vote), /datum/vote/map_vote, vote_initiator_name = "Map Rotation", forced = TRUE)

	if(time_passed > time_till_roundend && !roundend_started)
		roundend_started = TRUE

	if(daytime_started)
		for(var/mob/living/carbon/human/human as anything in GLOB.human_list)
			if(QDELETED(human))
				continue
			human.apply_status_effect(/datum/status_effect/day_time_notif)
			human.apply_status_effect(/datum/status_effect/sunlight_burning)

/datum/controller/subsystem/city_time/proc/extend_round(amount)
	time_till_daytime += amount * SSticker.city_time_rate_multiplier
	time_till_roundend += amount * SSticker.city_time_rate_multiplier
	night_extended = TRUE
	total_extension += amount // CRIMSON EDIT ADDITION
	var/sunrise = sunrise_text()
	for(var/datum/escape_menu/menu as anything in GLOB.escape_menus)
		menu.send_update(list("sunrise" = sunrise))
	world.update_status()
	log_admin("the night was extended by [DisplayTimeText(amount)], sunrise is now at round time [sunrise].")
	message_admins("the night was extended by [DisplayTimeText(amount)], sunrise is now at round time [sunrise].")

/// the round time sunrise happens at, or null if the night hasnt been extended
/datum/controller/subsystem/city_time/proc/sunrise_text(format = "hh:mm:ss")
	if(night_extended)
		return time2text(time_till_roundend / SSticker.city_time_rate_multiplier, format, NO_TIMEZONE)

/// Full length of time it takes to transition the lights
#define TRANSITION_TIME 2.5 MINUTES
/// How many cycles the transition is broken up into. Expensive to increase but makes the transition smoother
#define COLOR_CYCLES 3
/datum/controller/subsystem/city_time/proc/transition_light(end_color = GLOB.base_starlight_color, end_range = GLOB.starlight_range, end_power = GLOB.starlight_power)
	set waitfor = FALSE
	var/start_color = GLOB.base_starlight_color
	var/start_range = GLOB.starlight_range
	var/start_power = GLOB.starlight_power

	for(var/i in 1 to COLOR_CYCLES - 1)
		var/walked_color = hsl_gradient(i/COLOR_CYCLES, 0, start_color, 1, end_color)
		var/walked_range = LERP(start_range, end_range, i/COLOR_CYCLES)
		var/walked_power = LERP(start_power, end_power, i/COLOR_CYCLES)
		set_starlight_over_ticks(walked_color, walked_range, walked_power)
		sleep(TRANSITION_TIME/COLOR_CYCLES)
	GLOB.base_starlight_color = end_color
	set_starlight_over_ticks(end_color, end_range, end_power)
	sleep(TRANSITION_TIME/COLOR_CYCLES)
	shifting_colors = FALSE
#undef COLOR_CYCLES
#undef TRANSITION_TIME

/// set_starlight() but with CHECK_TICK. every outdoor turf is a light, so doing them all in one go froze the server for half a second
/proc/set_starlight_over_ticks(star_color, range, power)
	var/old_star_color = GLOB.starlight_color
	GLOB.starlight_color = star_color
	// CRIMSON EDIT ADDITION START - CITY_TIME - the next transition starts from these, without them every dawn stage would dip back to night first
	GLOB.starlight_range = range
	GLOB.starlight_power = power
	// CRIMSON EDIT ADDITION END
	for(var/turf/lit as anything in GLOB.starlight)
		lit.set_light(l_range = range, l_power = power, l_color = star_color)
		CHECK_TICK

	if(star_color == old_star_color)
		return

	for(var/obj/light as anything in GLOB.starlight_objects)
		light.color = star_color
	SEND_GLOBAL_SIGNAL(COMSIG_STARLIGHT_COLOR_CHANGED, old_star_color, star_color)

/datum/controller/subsystem/city_time/proc/on_world_status(datum/source, list/entries)
	SIGNAL_HANDLER

	entries["time_till_daytime"] = time_till_daytime
	entries["time_till_roundend"] = time_till_roundend
