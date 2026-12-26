/datum/target_source/oview_typed/from_bb_key/cleanable
	typecache_key = BB_CLEANABLE_TARGETS

/datum/bt_node/ai_behavior/wait_for_cleaning/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/janitor = controller.pawn
	if(LAZYLEN(janitor.do_afters))
		return AI_BEHAVIOR_INSTANT
	return AI_BEHAVIOR_SUCCEEDED
