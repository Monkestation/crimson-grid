/datum/bt_node/ai_behavior/human_react_bouncer
	var/speech_target_key = BB_BOUNCER_SPEECH_TARGET
	var/speech_type_key = BB_BOUNCER_SPEECH_TYPE
	COOLDOWN_DECLARE(repeat_cd)
	var/repeat_delay = 8 SECONDS
	var/resume_neutral_direction_delay = 4 SECONDS

/datum/bt_node/ai_behavior/human_react_bouncer/perform(seconds_per_tick, datum/ai_controller/controller)
	var/async_flags = handle_async()
	if(async_flags)
		return async_flags

	if(!controller.blackboard_key_exists(speech_target_key))
		if(controller.blackboard[speech_type_key])
			controller.clear_blackboard_key(speech_type_key)
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED
	if(!controller.blackboard_key_exists(speech_type_key))
		controller.clear_blackboard_key(speech_target_key)
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED
	if(!COOLDOWN_FINISHED(src, repeat_cd) || HAS_TRAIT(controller.pawn, TRAIT_THINKING_IN_CHARACTER))
		return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_FAILED

	return start_async()

/datum/bt_node/ai_behavior/human_react_bouncer/perform_async(datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	var/mob/living/annoyer = astype(controller.blackboard[speech_target_key])
	var/phrase = controller.get_socialrole_reaction(controller.blackboard[speech_type_key])
	controller.clear_blackboard_key(speech_target_key)
	controller.clear_blackboard_key(speech_type_key)
	if(!annoyer || !phrase)
		finish_async(AI_BEHAVIOR_FAILED)
		return

	COOLDOWN_START(src, repeat_cd, repeat_delay)
	addtimer(CALLBACK(living_pawn, TYPE_PROC_REF(/mob, face_atom), annoyer), rand(0.3 SECONDS, 0.7 SECONDS))
	ADD_TRAIT(living_pawn, TRAIT_THINKING_IN_CHARACTER, REF(src))
	living_pawn.create_typing_indicator()
	var/typing_delay = max(3 SECONDS, round(length_char(phrase) * 0.5))
	sleep(typing_delay)

	REMOVE_TRAIT(living_pawn, TRAIT_THINKING_IN_CHARACTER, REF(src))
	living_pawn.remove_typing_indicator()

	if(!async_still_valid())
		return

	addtimer(CALLBACK(living_pawn, TYPE_PROC_REF(/atom, setDir), initial(living_pawn.dir)), resume_neutral_direction_delay)
	living_pawn.say(phrase, forced = "AI Controller")
	finish_async(AI_BEHAVIOR_SUCCEEDED)
