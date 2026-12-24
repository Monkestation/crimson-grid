/datum/ai_movement/navmap_astar/npc_pickup/start_moving_towards(datum/ai_controller/controller, atom/current_movement_target, min_distance, delay_override)
	. = ..()
	if(.)
		RegisterSignal(., COMSIG_MOVELOOP_NAVMAP_FINISHED_PATHING, PROC_REF(on_pickup_path))

/datum/ai_movement/navmap_astar/npc_pickup/proc/on_pickup_path(datum/move_loop/has_target/navmap_astar/source, list/path, list/actions)
	SIGNAL_HANDLER
	if(length(path) || get_dist(source.moving, source.target) <= source.minimum_distance)
		return
	var/datum/ai_controller/controller = source.extra_info
	if(controller && moving_controllers[controller] == source.target)
		fail_movement(controller)

/// Base equip behavior; handles blacklist updates and key cleanup on finish
/datum/bt_node/ai_behavior/human_equip
	var/target_key

/datum/bt_node/ai_behavior/human_equip/finish_action(datum/ai_controller/controller, success)
	. = ..()
	var/obj/item/target = controller.blackboard[target_key]
	if(QDELETED(target) || controller.cancelled_during_tick)
		return
	if(!success)
		controller.set_blackboard_key_assoc(BB_ITEMS_BLACKLISTED, target, TRUE)
	controller.clear_blackboard_key(target_key)

/// Equip a weapon off the ground
/datum/bt_node/ai_behavior/human_equip/ground_or_self

/datum/bt_node/ai_behavior/human_equip/ground_or_self/setup(datum/ai_controller/controller)
	var/obj/item/target = controller.blackboard[target_key]
	return !QDELETED(target)

/datum/bt_node/ai_behavior/human_equip/ground_or_self/perform(seconds_per_tick, datum/ai_controller/controller)
	var/async_flags = handle_async()
	if(async_flags)
		return async_flags

	// Someone may have picked it up while we walked over, don't yank it out of their inventory.
	var/obj/item/target = controller.blackboard[target_key]
	if(QDELETED(target) || (!isturf(target.loc) && !controller.pawn.contains(target)))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED
	if(isturf(target.loc) && !controller.pawn.Adjacent(target))
		controller.note_unreachable_target(target)
		controller.clear_blackboard_key(target_key)
		return AI_BEHAVIOR_FAILED

	return start_async()

/datum/bt_node/ai_behavior/human_equip/ground_or_self/perform_async(datum/ai_controller/controller)
	var/result = equip_item(controller)
	if(!async_still_valid())
		return
	finish_async(result ? AI_BEHAVIOR_SUCCEEDED : AI_BEHAVIOR_FAILED)

/// Shared item equip proc
/datum/bt_node/ai_behavior/human_equip/proc/equip_item(datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	var/obj/item/target = controller.blackboard[target_key]
	var/best_force = controller.blackboard[BB_BEST_WEAPON_STATS]

	if(!isturf(living_pawn.loc) || QDELETED(target) || target.anchored)
		return FALSE

	var/our_force = target.rough_combat_value(living_pawn)
	var/upgrading = our_force > best_force || (isgun(target) && living_pawn.st_get_stat(STAT_FIREARMS) > 0)
	if(!living_pawn.is_holding(target))
		if(!(living_pawn.mobility_flags & MOBILITY_PICKUP))
			return FALSE
		if(target.loc == living_pawn && !living_pawn.temporarilyRemoveItemFromInventory(target))
			return FALSE
		if(upgrading)
			living_pawn.drop_all_held_items()
		if(!living_pawn.put_in_hands(target) || QDELETED(target) || !living_pawn.is_holding(target))
			return FALSE

	if(target != living_pawn.get_active_held_item())
		living_pawn.swap_hand(living_pawn.get_held_index_of_item(target))
	if(upgrading)
		controller.set_blackboard_key(BB_BEST_WEAPON_STATS, our_force)
	return TRUE
