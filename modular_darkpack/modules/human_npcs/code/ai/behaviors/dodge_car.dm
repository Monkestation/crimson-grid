/obj/darkpack_car/proc/threatens_turf(turf/target)
	if(!target || !speed || !isturf(loc) || target.z != z)
		return FALSE
	var/angle = speed < 0 ? REVERSE_ANGLE(movement_vector) : movement_vector
	return (target in get_line(src, get_turf_in_angle(angle, loc, 3)))

/datum/bt_node/ai_behavior/dodge_car
	/// key for the car to dodge away from
	var/car_key = BB_INCOMING_CAR


/datum/bt_node/ai_behavior/dodge_car/perform(seconds_per_tick, datum/ai_controller/npc/controller)
	var/obj/darkpack_car/car = astype(controller.blackboard[car_key])
	controller.clear_blackboard_key(car_key)
	var/mob/living/pawn = controller.pawn
	if(!istype(pawn) || QDELETED(car) || !car.threatens_turf(pawn.loc))
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED

	var/angle = car.speed < 0 ? REVERSE_ANGLE(car.movement_vector) : car.movement_vector
	var/list/dodge_direction = list(
		SIMPLIFY_DEGREES(angle + 45),
		SIMPLIFY_DEGREES(angle - 45),
		SIMPLIFY_DEGREES(angle + 90),
		SIMPLIFY_DEGREES(angle - 90),
	)
	for(var/dir_angle in dodge_direction)
		var/turf/destination = get_step(pawn, angle2dir(dir_angle))
		if(!destination || destination.is_blocked_turf(source_atom = pawn))
			dodge_direction.Remove(dir_angle)
	if(!length(dodge_direction) || !step(pawn, angle2dir(pick(dodge_direction)), pawn.cached_multiplicative_slowdown))
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED
	controller.dodged_car = WEAKREF(car)
	COOLDOWN_START(controller, car_dodge, 5 SECONDS)
	if(prob(50))
		var/mob/living/carbon/human/npc/npc_pawn = astype(pawn)
		if(npc_pawn?.socialrole)
			npc_pawn.realistic_say(npc_pawn.socialrole.get_phrase("car_dodged_phrases"), stop_moving = FALSE)

	return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_SUCCEEDED
