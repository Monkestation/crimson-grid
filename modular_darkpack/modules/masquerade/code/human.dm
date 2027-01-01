/mob/proc/start_blood_hunt(reason)
	SSbloodhunt.hunted |= src
	ADD_TRAIT(src, TRAIT_HUNTED, BLOODHUNT_TRAIT)
	SSbloodhunt.update_alert()
	for(var/player_mob in GLOB.kindred_list)
		to_chat(player_mob, span_bold("The Blood Hunt after [span_warning("[real_name]")] has been announced! <br>Reason: [reason]"))
		SEND_SOUND(player_mob, sound('modular_darkpack/master_files/sounds/announce.ogg'))


/mob/proc/clear_blood_hunt()
	SSbloodhunt.hunted -= src
	REMOVE_TRAIT(src, TRAIT_HUNTED, BLOODHUNT_TRAIT)
	SSbloodhunt.update_alert()
	for(var/player_mob in GLOB.kindred_list)
		to_chat(player_mob, span_bold("The Blood Hunt after [span_green("[real_name]")] is over!"))
		SEND_SOUND(player_mob, sound('modular_darkpack/master_files/sounds/announce.ogg'))
