
/datum/transport_controller/linear/elevator
	/// Assoc list of key of "[z level]" : value of desired direction from that floor.
	var/list/floor_queue = list()
	var/start_elevator_timerid
	/// Direction of elevator motion. null if elevator is at rest
	var/current_elevator_direction
	COOLDOWN_DECLARE(hold_open_cooldown)

/datum/transport_controller/linear/elevator/proc/add_to_queue(target_z, datum/callback/loop_callback, mob/user, direction)
	var/obj/structure/transport/linear/prime_lift = return_closest_platform_to_z(target_z)
	var/lift_z = prime_lift.z
	// We're already at the desired z-level!
	if(target_z == lift_z)
		return FALSE

	var/floor_key = "[target_z]"
	if(floor_queue[floor_key])
		check_floor_queue(loop_callback, user) // emergency fallback
		return
	if(!direction)
		// Direction (up/down) needed to go to reach target_z
		direction = lift_z < target_z ? UP : DOWN
	if(direction == current_elevator_direction) // enables prioritizing floors along direction of travel
		floor_queue.Insert(1, floor_key)
	floor_queue[floor_key] = direction
	check_floor_queue(loop_callback, user)
	return TRUE

/datum/transport_controller/linear/elevator/proc/check_floor_queue(datum/callback/loop_callback, mob/user, duration = 1.5 SECONDS)
	if(!LAZYLEN(floor_queue))
		return
	if(controller_status & CONTROLS_LOCKED) // elevation is in motion
		return
	if(timeleft(start_elevator_timerid))
		return
	var/desired_z_level = text2num(floor_queue[1])
	start_elevator_timerid = addtimer(CALLBACK(src, PROC_REF(move_to_zlevel), desired_z_level, loop_callback, user), duration, TIMER_UNIQUE|TIMER_STOPPABLE|TIMER_DELETE_ME)

/datum/transport_controller/linear/elevator/proc/hold_doors_open(datum/callback/loop_callback, mob/user)
	if(!COOLDOWN_FINISHED(src, hold_open_cooldown))
		return
	if(controller_status & CONTROLS_LOCKED) // elevation is in motion
		return
	open_lift_doors_callback()
	if(timeleft(start_elevator_timerid) < 2 SECONDS)
		deltimer(start_elevator_timerid)
		check_floor_queue(loop_callback, user, duration = 2 SECONDS)
	COOLDOWN_START(src, hold_open_cooldown, 1 SECONDS)

/datum/transport_controller/linear/elevator/controls_lock(state)
	. = ..()
	if(!state) // elevator stopped
		current_elevator_direction = null

/datum/transport_controller/linear/elevator/move_to_zlevel(target_z, datum/callback/loop_callback, mob/user)
	if(!isnum(target_z) || target_z <= 0)
		CRASH("[type] move_to_zlevel was passed an invalid target_z ([target_z]).")

	var/obj/structure/transport/linear/prime_lift = return_closest_platform_to_z(target_z)
	var/lift_z = prime_lift.z
	// We're already at the desired z-level!
	if(target_z == lift_z)
		floor_queue -= "[target_z]"
		check_floor_queue(loop_callback, user) // emergency fallback
		return FALSE

	// The amount of z levels between the our and target_z
	var/z_difference = abs(target_z - lift_z)
	// Direction (up/down) needed to go to reach target_z
	var/direction = lift_z < target_z ? UP : DOWN

	// We can't go that way anymore, or possibly ever
	if(!Check_lift_move(direction))
		floor_queue -= "[target_z]"
		check_floor_queue(loop_callback, user) // emergency fallback
		return FALSE

	// Okay we're ready to start moving now.
	controls_lock(TRUE)

	deltimer(start_elevator_timerid)
	// Close all lift doors
	var/list/doors = update_lift_doors(action = CYCLE_CLOSED)
	sleep(1.1 SECONDS)
	for(var/obj/door as anything in doors)
		if(!door.density) // a door failed to close, do not move and reattempt
			door.balloon_alert_to_viewers("contact alarm goes off!", vision_distance = COMBAT_MESSAGE_RANGE)
			playsound(door, 'sound/items/weapons/gun/general/empty_alarm.ogg', 25, FALSE)
			controls_lock(FALSE)
			check_floor_queue(loop_callback, user)
			return FALSE

	// Send out a signal that we're going
	SEND_SIGNAL(src, COMSIG_LIFT_SET_DIRECTION, direction)
	current_elevator_direction = direction
	var/travel_speed = prime_lift.elevator_vertical_speed

	// Approach the desired z-level one step at a time
	for(var/i in 1 to z_difference)
		if(LAZYLEN(floor_queue) > 1)
			var/stop_early = FALSE
			for(var/level in get_zs_we_are_on())
				// We arrived at a floor that is along the way
				if(LAZYACCESS(floor_queue, "[level]") == direction)
					stop_early = TRUE
					break
			if(stop_early)
				break
		if(!Check_lift_move(direction))
			break
		if(loop_callback && !loop_callback.Invoke())
			break
		// move_after_delay will set up a timer and cause us to move after a time
		move_after_delay(
			lift_move_duration = travel_speed,
			direction = direction,
			user = user,
		)
		// and we don't want to send another request until the timer's done
		stoplag(travel_speed + 0.1 SECONDS)
		if(QDELETED(src) || QDELETED(prime_lift))
			return

	var/list/arrival_z_levels = get_zs_we_are_on()
	update_lift_doors(arrival_z_levels, action = CYCLE_OPEN, ding = 'modular_vcg/sound/machines/elevator_arrival.ogg', ding_vol = 100, ding_vary = FALSE)
	for(var/floor in arrival_z_levels)
		floor_queue -= "[floor]"
	SEND_SIGNAL(src, COMSIG_LIFT_SET_DIRECTION, 0)
	controls_lock(FALSE)
	check_floor_queue(loop_callback, duration = 3.5 SECONDS)
	return TRUE
