///Random speech behavior, for speech thats random
/datum/bt_node/ai_behavior/realistic_speech
	time_between_perform = 1 SECONDS
	/// Chance that the mob will speak.
	var/speech_chance = 1
	/// Var on the social role to pull from
	var/speech_type

/datum/bt_node/ai_behavior/realistic_speech/perform(seconds_per_tick, datum/ai_controller/controller)
	var/mob/living/pawn = controller.pawn
	if(!istype(pawn) || HAS_TRAIT(pawn, TRAIT_THINKING_IN_CHARACTER) || !prob(speech_chance))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	var/phrase = controller.get_socialrole_reaction(speech_type)
	if(!phrase || !pawn.realistic_say(phrase, stop_moving = FALSE, source = REF(src)))
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	return AI_BEHAVIOR_INSTANT | AI_BEHAVIOR_SUCCEEDED


/datum/ai_controller/proc/get_socialrole_reaction(speech_type)
	var/datum/socialrole/my_role

	var/mob/living/carbon/human/npc/npc_pawn = pawn
	if(!istype(npc_pawn))
		return

	my_role = npc_pawn.socialrole
	if(!istype(my_role))
		return
	return my_role.get_phrase(speech_type)
