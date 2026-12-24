#define NPC_PATROL_HISTORY_LENGTH 5

/datum/bt_node/ai_behavior/find_npcbeacon
	/// Blackboard key to store the found landmark.
	var/target_key = BB_TRAVEL_DESTINATION
	var/stale_target_key = BB_STALE_PATROL_BEACONS

/datum/bt_node/ai_behavior/find_npcbeacon/perform(seconds_per_tick, datum/ai_controller/controller)
	var/energy = controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_ENERGY)
	if(energy < NPC_PATROL_MIN_ENERGY)
		controller.clear_blackboard_key(target_key)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if(controller.blackboard_key_exists(target_key))
		return AI_BEHAVIOR_SUCCEEDED
	if(!prob(energy))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/atom/pawn = controller.pawn
	var/list/beacons = GLOB.npc_beacons[pawn.z]
	if(!length(beacons))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/list/past_destinations = controller.blackboard[stale_target_key]
	var/list/possible_destinations = list()
	for(var/obj/effect/landmark/npcbeacon/beacon as anything in beacons)
		var/distance = get_dist(pawn, beacon)
		if(distance <= 0 || distance > AI_MAX_PATH_LENGTH || (beacon in past_destinations))
			continue
		possible_destinations += beacon

	if(length(past_destinations) && (length(past_destinations) >= NPC_PATROL_HISTORY_LENGTH || !length(possible_destinations)))
		controller.remove_from_blackboard_lazylist_key(stale_target_key, past_destinations[1])
	if(!length(possible_destinations))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/obj/effect/landmark/npcbeacon/destination = pick(possible_destinations)
	controller.insert_blackboard_key_lazylist(stale_target_key, destination)
	controller.set_blackboard_key(target_key, destination)
	return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_SUCCEEDED

#undef NPC_PATROL_HISTORY_LENGTH

/datum/ai_movement/navmap_astar/npc_patrol
	max_pathing_attempts = 8

/datum/bt_node/ai_behavior/move_to_target/npcbeacon
	target_key = BB_TRAVEL_DESTINATION
	required_dist = 0
	movement_type = /datum/ai_movement/navmap_astar/npc_patrol

/datum/bt_node/ai_behavior/move_to_target/npcbeacon/setup(datum/ai_controller/controller)
	var/atom/target = controller.blackboard[target_key]
	if(QDELETED(target) || target.z != controller.pawn.z || get_dist(controller.pawn, target) > AI_MAX_PATH_LENGTH)
		controller.clear_blackboard_key(target_key)
		return FALSE
	return ..()

/datum/bt_node/ai_behavior/move_to_target/npcbeacon/finish_action(datum/ai_controller/controller, succeeded)
	if(succeeded || movement_failed)
		controller.clear_blackboard_key(target_key)
	return ..()

/datum/bt_node/ai_behavior/move_to_target/npc_interaction/finish_action(datum/ai_controller/controller, succeeded)
	var/atom/failed_target = movement_failed && !controller.cancelled_during_tick ? tracked_target : null
	. = ..()
	if(!QDELETED(failed_target) && failed_target == controller.blackboard[target_key])
		controller.note_unreachable_target(failed_target)
		controller.clear_blackboard_key(target_key)

/datum/bt_node/ai_behavior/move_to_target/npc_home
	COOLDOWN_DECLARE(return_retry)

/datum/bt_node/ai_behavior/move_to_target/npc_home/setup(datum/ai_controller/npc/controller)
	if(!COOLDOWN_FINISHED(src, return_retry) || !controller.can_return_home())
		return FALSE
	return ..()

/datum/bt_node/ai_behavior/move_to_target/npc_home/finish_action(datum/ai_controller/controller, succeeded)
	if(movement_failed && !controller.cancelled_during_tick)
		COOLDOWN_START(src, return_retry, 10 SECONDS)
	return ..()

/datum/bt_node/ai_behavior/face_job_station/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/pawn = controller.pawn
	var/atom/station = controller.blackboard[BB_NPC_JOB_STATION]
	if(QDELETED(station) || pawn.loc != controller.blackboard[BB_CURRENT_HOME])
		return AI_BEHAVIOR_FAILED

	if(HAS_TRAIT(pawn, TRAIT_THINKING_IN_CHARACTER))
		return AI_BEHAVIOR_SUCCEEDED

	var/station_dir = get_dir(pawn, station)
	if(ISDIAGONALDIR(station_dir))
		station_dir = abs(station.x - pawn.x) < abs(station.y - pawn.y) ? NSCOMPONENT(station_dir) : EWCOMPONENT(station_dir)
	if(pawn.dir != station_dir)
		pawn.face_atom(station)
	return AI_BEHAVIOR_SUCCEEDED
