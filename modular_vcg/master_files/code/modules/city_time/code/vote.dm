#define EXTEND_NIGHT_WINDOW (20 MINUTES)

/datum/vote/extend_night
	var/alist/called_by_ckey = alist()

/datum/vote/extend_night/proc/time_until_sunrise()
	if(SScity_time.daytime_started || SScity_time.roundend_started)
		return 0
	return SScity_time.time_till_daytime - city_time_passed()

/datum/vote/extend_night/can_be_initiated(forced)
	. = ..()
	if(. != VOTE_AVAILABLE)
		return .

	var/time_left = time_until_sunrise()
	if(time_left <= 0)
		return "The night has already ended."
	if(!forced && (!SSticker.IsRoundInProgress() || time_left > EXTEND_NIGHT_WINDOW * SSticker.city_time_rate_multiplier))
		return "You can only call this vote in the last [DisplayTimeText(EXTEND_NIGHT_WINDOW)] of the night."
	return VOTE_AVAILABLE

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
	if(time_until_sunrise() <= 0)
		return
	return ..()

#undef EXTEND_NIGHT_WINDOW
