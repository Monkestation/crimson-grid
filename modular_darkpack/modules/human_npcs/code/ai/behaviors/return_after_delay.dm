/// Sets a cooldown to inform we have been away from a given turf for too long
/datum/bt_node/ai_behavior/check_away_from_turf
	time_between_perform = 2 SECONDS
	var/turf_key // = BB_CURRENT_HOME
	var/cooldown_key // = BB_YEARN_FOR_HOME_COOLDOWN
	var/cooldown_length // = 30 SECONDS

/datum/bt_node/ai_behavior/check_away_from_turf/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/pawn = controller.pawn

	if(!controller.blackboard_key_exists(turf_key))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	if(get_turf(pawn) == controller.blackboard[turf_key])
		controller.set_blackboard_key(cooldown_key, world.time + cooldown_length)

	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED
