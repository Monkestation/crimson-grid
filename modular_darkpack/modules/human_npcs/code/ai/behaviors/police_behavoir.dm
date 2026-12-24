/datum/target_source/npc_criminals

/datum/target_source/npc_criminals/collect_candidates(mob/living/pawn, datum/ai_controller/controller, range)
	var/list/candidates = list()
	var/pawn_z = pawn.z
	var/pawn_x = pawn.x
	var/pawn_y = pawn.y
	// Check nearby players via spatial grid (catches admin-VV'd warrants too) and globally wanted humans
	for(var/mob/living/carbon/human/candidate in SSspatial_grid.orthogonal_range_search(pawn, SPATIAL_GRID_CONTENTS_TYPE_CLIENTS, range))
		if(!candidate.warrant || candidate == pawn || !isturf(candidate.loc))
			continue
		if(abs(candidate.x - pawn_x) > range || abs(candidate.y - pawn_y) > range)
			continue
		if(can_see(pawn, candidate, range))
			candidates |= candidate
	for(var/mob/living/carbon/human/wanted as anything in GLOB.wanted_humans)
		if(!wanted.warrant || wanted == pawn || !isturf(wanted.loc) || wanted.z != pawn_z)
			continue
		if(abs(wanted.x - pawn_x) > range || abs(wanted.y - pawn_y) > range)
			continue
		if(can_see(pawn, wanted, range))
			candidates |= wanted
	return candidates

/datum/bt_node/ai_behavior/acquire_target/find_criminals
	target_key = BB_CURRENT_TARGET
	target_source = /datum/target_source/npc_criminals
	targeting_strategy = /datum/targeting_strategy/find_criminals
	time_between_perform = 1 SECONDS
	target_loss_distance = 0

/datum/bt_node/ai_behavior/acquire_target/find_criminals/should_keep_target(datum/ai_controller/controller, datum/targeting_strategy/strategy, datum/target_priority_strategy/priority_strategy, atom/current_target, resolved_vision_range)
	if(isliving(current_target) && (current_target in controller.blackboard[BB_BASIC_MOB_RETALIATE_LIST]))
		var/datum/targeting_strategy/attack = GET_TARGETING_STRATEGY(/datum/targeting_strategy/basic/npc_attack)
		return attack.is_valid_target(controller.pawn, current_target, /datum/bt_node/ai_behavior/acquire_target/target_from_retaliate_list::vision_range, controller)
	return ..()

/datum/targeting_strategy/find_criminals
	parent_type = /datum/targeting_strategy/basic/npc_attack

/datum/targeting_strategy/find_criminals/is_valid_target(mob/living/living_mob, atom/the_target, vision_range, datum/ai_controller/controller = null)
	var/mob/living/carbon/human/human_target = astype(the_target)
	if(!controller || !human_target?.warrant || human_target == living_mob || QDELETED(human_target))
		return FALSE

	if(human_target != controller.blackboard[BB_CURRENT_TARGET] && !prob(controller.get_npc_attribute(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY)))
		return FALSE
	return ..()
