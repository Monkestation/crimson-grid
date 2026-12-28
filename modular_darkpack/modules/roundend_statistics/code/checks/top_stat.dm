/// whoever has the highest value of a ROUND_STAT_* stat
/datum/roundend_check/top_stat
	abstract_type = /datum/roundend_check/top_stat
	/// ROUND_STAT_* key we compare between players
	var/stat

/datum/roundend_check/top_stat/get_text()
	var/list/amounts = list()
	for(var/datum/mind/player_mind as anything in roundend_player_minds())
		var/amount = LAZYACCESS(player_mind.round_stats, stat)
		if(amount)
			amounts[player_mind] = amount
	var/datum/mind/top_mind = roundend_top_key(amounts)
	if(!top_mind)
		return null
	return get_top_text(roundend_character(top_mind.current, top_mind.name, player_mind = top_mind), amounts[top_mind])

/// returns the line shown for the top player
/datum/roundend_check/top_stat/proc/get_top_text(name, amount)
	return null

/datum/roundend_check/top_stat/blood_drunk
	category = ROUNDEND_CATEGORY_BLOOD
	stat = ROUND_STAT_BLOOD_DRUNK

/datum/roundend_check/top_stat/blood_drunk/get_top_text(name, amount)
	return "[name] drank deepest of the kine of [CITY_NAME] tonight, taking [amount] blood point\s to sate the Hunger."

/datum/roundend_check/top_stat/frenzies
	category = ROUNDEND_CATEGORY_BEAST
	stat = ROUND_STAT_FRENZIES

/datum/roundend_check/top_stat/frenzies/get_top_text(name, amount)
	return "[name] surrendered to the Beast more than any other tonight - [amount] [amount == 1 ? "frenzy" : "frenzies"] in all."
