/mob/living/proc/realistic_say(message, stop_moving = TRUE, source = CURRENTLY_TYPING_TRAIT)
	if(stop_moving)
		GLOB.move_manager.stop_looping(src)

	if(!message)
		return FALSE
	if(stat >= HARD_CRIT)
		return FALSE
	if(HAS_TRAIT(src, TRAIT_THINKING_IN_CHARACTER))
		return FALSE

	start_fake_talking(message, source)
	return TRUE

/mob/living/proc/start_fake_talking(message, source)
	ADD_TRAIT(src, TRAIT_THINKING_IN_CHARACTER, source)
	create_typing_indicator()
	var/typing_delay = max(3 SECONDS, round(length_char(message) * 0.5))

	var/timer_id = addtimer(CALLBACK(src, PROC_REF(finish_fake_talking), message, source), typing_delay, TIMER_STOPPABLE)
	if(isnpc(src))
		var/mob/living/carbon/human/npc/npc_self = src
		npc_self.talk_finish_timer = timer_id

/mob/living/proc/finish_fake_talking(message, source)
	if(isnpc(src))
		var/mob/living/carbon/human/npc/npc_self = src
		npc_self.talk_finish_timer = null
	remove_typing_indicator()
	REMOVE_TRAIT(src, TRAIT_THINKING_IN_CHARACTER, source)
	say(message, forced = "AI Controller")
