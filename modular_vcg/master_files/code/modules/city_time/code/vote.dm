/datum/vote/extend_night
	var/alist/called_by_ckey = alist()

/datum/vote/extend_night/proc/night_has_ended()
	return SScity_time.daytime_started || SScity_time.roundend_started || city_time_passed() >= SScity_time.time_till_daytime

/datum/vote/extend_night/can_be_initiated(forced)
	. = ..()
	if(. == VOTE_AVAILABLE && night_has_ended())
		return "The night has already ended."

/datum/vote/extend_night/create_vote(mob/vote_creator)
	if(!vote_creator || GLOB.admin_datums[vote_creator.ckey])
		return ..()

	if(called_by_ckey[vote_creator.ckey])
		to_chat(vote_creator, span_warning("You've already called an Extend Night vote this round."))
		return FALSE

	. = ..()
	if(.)
		called_by_ckey[vote_creator.ckey] = TRUE

/datum/vote/extend_night/finalize_vote(winning_option)
	if(night_has_ended())
		return
	return ..()
