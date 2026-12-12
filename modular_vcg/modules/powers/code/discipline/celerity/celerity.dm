//increased durations cause no more passive stuff

/datum/status_effect/celerity/nextmove_modifier(atom/fired_from)
	if(isgun(fired_from))
		return 1
	return click_cooldown_modifier

/datum/discipline_power/celerity/one

	duration_length = 3 TURNS

/datum/discipline_power/celerity/two

	duration_length = 3 TURNS

/datum/discipline_power/celerity/three

	duration_length = 3 TURNS

/datum/discipline_power/celerity/four

	duration_length = 3 TURNS

/datum/discipline_power/celerity/five

	duration_length = 3 TURNS


/datum/discipline_power/celerity/one/post_gain()
	return

/datum/discipline_power/celerity/two/post_gain()
	return

/datum/discipline_power/celerity/three/post_gain()
	return

/datum/discipline_power/celerity/four/post_gain()
	return

/datum/discipline_power/celerity/five/post_gain()
	return
