/// the discipline used the most across the whole city
/datum/roundend_check/city_discipline
	category = ROUNDEND_CATEGORY_DISCIPLINES

/datum/roundend_check/city_discipline/get_text()
	var/list/city_disciplines = list()
	for(var/datum/mind/player_mind as anything in roundend_player_minds())
		var/list/disciplines_used = LAZYACCESS(player_mind.round_stats, ROUND_STAT_DISCIPLINES_USED)
		for(var/discipline_name in disciplines_used)
			city_disciplines[discipline_name] += disciplines_used[discipline_name]
	var/favorite = roundend_top_key(city_disciplines)
	if(!favorite)
		return null
	return "[favorite] was called upon [city_disciplines[favorite]] time\s across [CITY_NAME]."
