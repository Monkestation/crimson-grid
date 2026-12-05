/mob/compose_message(atom/movable/speaker, datum/language/message_language, raw_message, radio_freq, radio_freq_name, radio_freq_color, list/spans, list/message_mods = list(), visible_name = FALSE, source)
	var/datum/weakref/magic_voice_ref = message_mods[MODE_MAGIC_VOICE_OWNER]
	var/mob/living/magic_voice_owner = magic_voice_ref?.resolve()
	if(magic_voice_owner && mind?.guestbook)
		var/known_name = (src == magic_voice_owner) ? magic_voice_owner.real_name : LAZYACCESS(mind.guestbook.known_names, magic_voice_owner.real_name)
		var/namepart = known_name || magic_voice_owner.get_generic_name(prefixed = TRUE, lowercase = TRUE)
		if(speaker != magic_voice_owner)
			namepart += "'s voice"
		message_mods = message_mods.Copy()
		message_mods[MODE_SPEAKER_NAME_OVERRIDE] = namepart
	return ..(speaker, message_language, raw_message, radio_freq, radio_freq_name, radio_freq_color, spans, message_mods, visible_name, source)
