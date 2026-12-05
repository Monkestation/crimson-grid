/// move_to() for targets that don't move. One get_steps_to() call gives the whole route, instead of a fresh get_step_to() search every step.
/datum/move_manager/proc/move_to_cached_route(moving, chasing, delay, timeout, subsystem, priority, flags, datum/extra_info)
	return add_to_loop(moving, subsystem, /datum/move_loop/has_target/cached_route, priority, flags, extra_info, delay, timeout, chasing)

/datum/move_loop/has_target/cached_route
	var/list/route
	var/turf/route_position

/datum/move_loop/has_target/cached_route/Destroy()
	route_position = null
	return ..()

/datum/move_loop/has_target/cached_route/move()
	if(moving.loc != route_position)
		route = null
	if(!length(route))
		route = get_steps_to(moving, target)
	if(!length(route))
		moving.Move(null, NONE, FALSE, !(flags & MOVEMENT_LOOP_NO_DIR_UPDATE))
		return MOVELOOP_FAILURE

	var/step_dir = route[1]
	var/turf/next = get_step(moving, step_dir)
	var/atom/old_loc = moving.loc
	moving.Move(next, step_dir, FALSE, !(flags & MOVEMENT_LOOP_NO_DIR_UPDATE))
	if(QDELETED(src))
		return MOVELOOP_FAILURE
	if(moving.loc != next)
		route = null
		return old_loc != moving.loc ? MOVELOOP_SUCCESS : MOVELOOP_FAILURE
	route.Cut(1, 2)
	route_position = next
	return MOVELOOP_SUCCESS
