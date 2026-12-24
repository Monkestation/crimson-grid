/datum/bt_node/ai_behavior/acquire_target/find_criminals
	target_key = BB_CURRENT_TARGET
	target_source = /datum/target_source/oview_single_type/human_mob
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
