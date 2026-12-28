#define ROUNDEND_PATH_MAX 10
#define ROUNDEND_MASQUERADE_SCORE_MAX 5

/**
 * how each faction shows up on the roundend report, an alist of FACTION_* define -> faction info
 * factions with a chart_color get counted in the sects chart
 */
GLOBAL_ALIST_INIT(roundend_factions, alist(
	FACTION_CAMARILLA = list(
		"name" = "Camarilla",
		"css_class" = "roundend_camarilla",
		"chart_color" = "#4f0a0a",
		"flavor" = "The Tower stood tall tonight - but at what cost? The Jyhad lives in [CITY_NAME], and the young Kindred didn't even know they were pawns of a much larger game...",
	),
	FACTION_ANARCHS = list(
		"name" = "Anarchs",
		"css_class" = "roundend_anarchs",
		"chart_color" = "#3a3a3a",
		"flavor" = "Under the night sky of [CITY_NAME], Kindred of all sorts threw off the yokes of the Elders in hopes of a better future, as their focus on freedom allows hidden forces to organize a dark retribution - but of what kind?",
	),
	FACTION_SABBAT = list(
		"name" = "Sabbat",
		"css_class" = "roundend_sabbat",
		"chart_color" = "#0a0a0a",
		"flavor" = "The Sword of Caine brought the Code of Milan to [CITY_NAME]! As shovelheads roam the streets and the blood of the Elders is consumed by ambitious young Kindred in service of Caine, the Hunters of humanity take notice as the Masquerade is violated...",
	),
	FACTION_GIOVANNI = list(
		"name" = "Giovanni",
		"css_class" = "roundend_giovanni",
	),
))

/// city wide stats for the roundend report
/datum/controller/subsystem/ticker/proc/splat_statistics_report()
	var/list/sects = list()
	var/list/sect_colors = list()
	var/list/sect_flavor = list()
	for(var/faction in GLOB.roundend_factions)
		var/list/faction_info = GLOB.roundend_factions[faction]
		if(!faction_info["chart_color"])
			continue
		sects[faction_info["name"]] = 0
		sect_colors[faction_info["name"]] = faction_info["chart_color"]
		sect_flavor[faction_info["name"]] = faction_info["flavor"]
	var/list/clans = list()
	var/list/clan_colors = list()
	var/list/clan_flavor = list()
	var/list/tribes = list()

	for(var/datum/mind/player_mind as anything in roundend_player_minds())
		if(player_mind.round_stats?[ROUND_STAT_MATRIXED])
			continue
		var/faction = player_mind.has_antag_datum(/datum/antagonist/sabbatist) ? FACTION_SABBAT : player_mind.assigned_role.faction
		var/list/faction_info = faction && GLOB.roundend_factions[faction]
		if(faction_info?["name"] in sects)
			sects[faction_info["name"]]++

		var/mob/living/player = roundend_body(player_mind.current)
		if(!isliving(player))
			continue

		var/datum/subsplat/vampire_clan/clan = player.get_clan()
		if(clan)
			clans[clan.name]++
			clan_colors[clan.name] = clan.roundend_color
			clan_flavor[clan.name] = clan.roundend_flavor

		var/datum/splat/werewolf/shifter/garou/garou = get_garou_splat(player)
		if(garou?.tribe)
			tribes[garou.tribe.name]++

	var/list/parts = list()
	parts += "<div class='panel stationborder'>"
	parts += span_header("City Demographics")
	parts += court_report()
	parts += masquerade_report()
	parts += roundend_bar_chart("Sects", sects, sect_colors, sect_flavor)
	parts += roundend_bar_chart("Vampire Clans", clans, clan_colors, clan_flavor)
	// placeholder - garou tribes dont have flavor text yet
	parts += roundend_bar_chart("Garou Tribes", tribes)
	parts += notable_deeds_report()
	parts += "</div>"
	var/report = parts.Join()
	return "[roundend_portrait_styles(report)][report]"

/// the city's leaders and primogen, and if they survived
/datum/controller/subsystem/ticker/proc/court_report()
	var/alist/holders = alist()
	for(var/datum/mind/player_mind as anything in roundend_player_minds())
		if(player_mind.assigned_role.roundend_section && !player_mind.round_stats?[ROUND_STAT_MATRIXED])
			LAZYADD(holders[player_mind.assigned_role.type], player_mind)

	var/list/parts = list()
	parts += roundend_leader_lines("Leaders", ROUNDEND_LEADERS, holders, group_by_department = TRUE)
	parts += roundend_leader_lines("The Primogen Council", ROUNDEND_PRIMOGEN, holders)
	parts += "<br>"
	return parts.Join()

/// recorded events and roundend checks, grouped under their category headings
/datum/controller/subsystem/ticker/proc/notable_deeds_report()
	var/static/list/category_order = list(
		ROUNDEND_CATEGORY_DIABLERIE,
		ROUNDEND_CATEGORY_EMBRACES,
		ROUNDEND_CATEGORY_BLOOD,
		ROUNDEND_CATEGORY_BEAST,
		ROUNDEND_CATEGORY_DISCIPLINES,
		ROUNDEND_CATEGORY_OCCULT,
		ROUNDEND_CATEGORY_CAERNS,
		ROUNDEND_CATEGORY_CITY,
		ROUNDEND_CATEGORY_RESPONSE_TEAMS,
		ROUNDEND_CATEGORY_DICE,
		ROUNDEND_CATEGORY_DEATHMATCH,
	)

	var/list/lines_by_category = list()
	for(var/event_type in valid_subtypesof(/datum/roundend_event))
		var/list/events = GLOB.roundend_events[event_type]
		if(!length(events))
			continue
		var/datum/roundend_event/first_event = events[1]
		lines_by_category[first_event.category] += first_event.summarize(events)
	for(var/check_type in valid_subtypesof(/datum/roundend_check))
		var/datum/roundend_check/check = new check_type()
		lines_by_category[check.category] += check.summarize()

	var/list/parts = list()
	for(var/category in category_order)
		var/list/lines = lines_by_category[category]
		if(length(lines))
			parts += "<br>[span_roundend_subheader(category)]<br>[span_roundend_tier(lines.Join("<br>"))]"
	if(!length(parts))
		return ""
	return "<br><br><b>Notable Events</b>[parts.Join()]"

/// the city's masquerade level and how well it held
/datum/controller/subsystem/ticker/proc/masquerade_report()
	var/static/list/masquerade_tiers = list(
		"The Masquerade has shattered in " + CITY_NAME + ". The Inquisition is coming, and Gehenna may not be far behind...",
		"The hunters gather in " + CITY_NAME + ", and the Kindred will not sleep safely for many nights to come.",
		"The Inquisition has opened a file on " + CITY_NAME + " - but how much do they know?",
		"The tabloids ran wild with strange stories tonight, as the police were left with more questions than answers.",
		"A few whispers, a few strange photographs - nothing the Camarilla couldn't bury.",
		"The Masquerade held. The kine of " + CITY_NAME + " slept soundly tonight, none the wiser...",
	)
	var/level = SSmasquerade.masquerade_level
	var/tier = roundend_tier(level, MASQUERADE_MAX_LEVEL, length(masquerade_tiers))
	return "<br><b>The Masquerade</b><br>[span_class("roundend_tier_[tier]", "[level]/[MASQUERADE_MAX_LEVEL]")][roundend_tier_text(masquerade_tiers, tier)]<br>"

/**
 * lines for every job in a roundend section, saying if each holder survived
 *
 * arguments:
 * * heading - bold heading shown above the lines
 * * section - ROUNDEND_LEADERS or ROUNDEND_PRIMOGEN
 * * holders - an alist of job type -> minds holding that job
 * * group_by_department - if we group the lines under their department's roundend_name
 */
/proc/roundend_leader_lines(heading, section, alist/holders, group_by_department = FALSE)
	var/list/groups = list()
	for(var/datum/job/job as anything in SSjob.all_occupations)
		if(job.roundend_section != section)
			continue
		var/group = ""
		if(group_by_department && length(job.departments_list))
			var/datum/job_department/department_type = job.departments_list[1]
			group = department_type::roundend_name || department_type::department_name
		var/list/parts = groups[group] || list()
		groups[group] = parts
		var/title = job.roundend_title || job.title
		if(!length(holders[job.type]))
			parts += "<br>[span_roundend_vacant("The [title] of [CITY_NAME] was absent tonight.")]"
			continue
		for(var/datum/mind/holder as anything in holders[job.type])
			var/mob/living/body = roundend_body(holder.current)
			var/line = "The [title], [roundend_character(body, holder.name, show_clan = length(job.allowed_clans) != 1, player_mind = holder)],"
			if(roundend_final_death(body))
				line = span_roundend_died("[line] [job.roundend_died]")
			else if(HAS_TRAIT(body, TRAIT_TORPOR))
				line = span_roundend_torpor("[line] fell into torpor, and [CITY_NAME] waits to see if they will rise again...")
			else
				var/list/faction_info = job.faction && GLOB.roundend_factions[job.faction]
				line = span_class(faction_info?["css_class"], "[line] [job.roundend_survived]")
			parts += "<br>[line]"
	if(!length(groups))
		return ""
	var/list/output = list("<br><b>[heading]</b>")
	for(var/group in groups)
		if(group)
			output += "<br>[span_roundend_subheader(group)]"
		output += groups[group]
	return "[output.Join()]<br>"

/// if a mind belongs to a player who actually joined the round, not deathmatch or another unassigned role
/proc/roundend_tracks_mind(datum/mind/player_mind)
	return player_mind?.key && !is_unassigned_job(player_mind.assigned_role)

/// minds of every player we track on the roundend report
/proc/roundend_player_minds()
	. = list()
	for(var/datum/mind/player_mind as anything in SSticker.minds)
		if(roundend_tracks_mind(player_mind))
			. += player_mind

/// the real body of a character, if theyre shapeshifted into an animal
/proc/roundend_body(mob/living/body)
	RETURN_TYPE(/mob/living)
	if(!isliving(body))
		return body
	var/datum/status_effect/shapechange_mob/shapechange = locate() in body.status_effects
	return shapechange?.caster_mob || body

/// the mind of a client's character this round, even if theyre in the lobby or lost their mind to final death
/proc/roundend_client_mind(client/player_client)
	RETURN_TYPE(/datum/mind)
	var/datum/mind/current_mind = player_client.mob?.mind
	if(roundend_tracks_mind(current_mind))
		return current_mind
	var/datum/mind/found_mind
	for(var/datum/mind/player_mind as anything in roundend_player_minds())
		if(player_mind.key != player_client.key || player_mind.round_stats?[ROUND_STAT_MATRIXED])
			continue
		if(!found_mind || isliving(player_mind.current))
			found_mind = player_mind
	return found_mind

/// age rank of a kindred, from fledgling to elder - anyone embraced this round is always a fledgling
/proc/roundend_kindred_rank(mob/living/carbon/human/kindred, datum/mind/player_mind)
	var/immortal_age = player_mind?.round_stats?[ROUND_STAT_EMBRACED] ? 0 : kindred.chronological_age - kindred.age
	return get_discipline_point_budget(immortal_age)["tier"]

/// bold, html encoded name
/proc/roundend_name(name)
	return "<b>[html_encode(name)]</b>"

/// face and bold name of a character, followed by their clan if theyre kindred and show_clan is TRUE
/proc/roundend_character(mob/living/character, name, show_clan = TRUE, datum/mind/player_mind = character?.mind)
	character = roundend_body(character)
	var/datum/subsplat/vampire_clan/clan = (show_clan && isliving(character)) ? character.get_clan() : null
	return "[roundend_portrait(player_mind, character)][roundend_name(name || character?.real_name)][clan ? " ([clan.name])" : ""]"

/// tier from 1 to tier_count for value out of max_value - anything above zero is above the lowest tier. each tier is colored by a .roundend_tier_* class in roundend.css
/proc/roundend_tier(value, max_value, tier_count)
	return value > 0 ? ceil(min(value, max_value) / max_value * (tier_count - 1)) + 1 : 1

/// flavor line for a tier, colored by its .roundend_tier_* class
/proc/roundend_tier_text(list/tier_texts, tier)
	return "<br>[span_class("roundend_tier roundend_tier_[tier]", tier_texts[tier])]"

/// key with the highest value in an assoc list - the first one wins ties
/proc/roundend_top_key(list/counts)
	var/top_key
	for(var/key in counts)
		if(isnull(top_key) || counts[key] > counts[top_key])
			top_key = key
	return top_key

/// if a body met final death, or doesnt exist anymore
/proc/roundend_final_death(mob/living/body)
	return !isliving(body) || body.stat == DEAD

/**
 * bar chart of counts, sorted highest to lowest, with the flavor text of every tied leader below it
 * returns an empty string if every count is zero
 *
 * arguments:
 * * title - bold heading shown above the chart
 * * counts - an assoc list of name -> count
 * * colors - optional assoc list of name -> bar color, generated from the name if missing
 * * flavor - optional assoc list of name -> flavor text
 */
/proc/roundend_bar_chart(title, list/counts, list/colors, list/flavor)
	var/highest = counts[roundend_top_key(counts)]
	if(!highest)
		return ""

	var/list/sorted_counts = sortTim(counts.Copy(), GLOBAL_PROC_REF(cmp_numeric_dsc), associative = TRUE)
	var/list/parts = list("<br><b>[title]</b>")
	parts += "<table class='roundend_chart'>"
	for(var/key in sorted_counts)
		var/count = sorted_counts[key]
		var/bar = count ? "<div class='roundend_chart_bar' style='width:[round(count / highest * 100)]%; background-color:[colors?[key] || roundend_chart_color(key)];'></div>" : ""
		parts += "<tr><td class='roundend_chart_name'>[html_encode(key)]</td><td class='roundend_chart_count'>[count]</td><td class='roundend_chart_bar_cell'>[bar]</td></tr>"
	parts += "</table>"

	for(var/key in sorted_counts)
		if(sorted_counts[key] != highest || !flavor?[key])
			continue
		var/leader_color = colors?[key] || roundend_chart_color(key)
		parts += "<div class='roundend_flavor' style='border-color:[leader_color]; color:[BlendRGB(leader_color, "#ffffff", 0.5)];'>[flavor[key]]</div>"
	return parts.Join()

/// muted color generated from a name, for bars without a set color
/proc/roundend_chart_color(key)
	return rgb(hex2num(copytext(md5(key), 1, 4)) % 360, 35, 26, space = COLORSPACE_HSL)

/// css class for the border of a surviving player's panel
/datum/controller/subsystem/ticker/proc/roundend_survived_border(mob/survivor)
	if(GLOB.sarcophagus_opened)
		return "redborder"
	if(survivor.mind?.round_stats?[ROUND_STAT_DIABLERIE])
		return "roundend_diablerie_border"
	if(survivor.mind?.round_stats?[ROUND_STAT_EMBRACED] || survivor.mind?.round_stats?[ROUND_STAT_GHOULED])
		return "roundend_embraced_border"
	return "greenborder"

/// line shown to a surviving player - gehenna if a sarcophagus got opened, then if they committed diablerie, then if they got embraced or ghouled
/datum/controller/subsystem/ticker/proc/roundend_survived_text(mob/survivor)
	if(GLOB.sarcophagus_opened)
		return span_redtext("AS A SARCOPHAGUS OF THE ANCIENT ANTEDILUVIANS IS OPENED, GEHENNA'S RED DAWN RISES OVER [uppertext(CITY_NAME)], THE DOOM OF ALL CAINITES...")
	var/list/victims = assoc_to_keys(survivor.mind?.round_stats?[ROUND_STAT_DIABLERIE])
	if(length(victims))
		return span_roundend_diablerie("You committed diablerie against [english_list(victims)] in [CITY_NAME] as their soul now melts into yours. You begin to have feelings, memories, and mannerisms which are not your own as your personhood is altered forevermore...")
	var/survivor_name = roundend_body(survivor.mind?.current)?.real_name || survivor.real_name
	var/embraced_clan = survivor.mind?.round_stats?[ROUND_STAT_EMBRACED]
	if(embraced_clan)
		return span_roundend_embraced("You were Embraced into Clan [embraced_clan] tonight, and rose from death as [survivor_name], one of the Damned.")
	var/ghouled_clan = survivor.mind?.round_stats?[ROUND_STAT_GHOULED]
	if(ghouled_clan)
		return span_roundend_embraced("You were made a ghoul of a [ghouled_clan] tonight, and walk on as [survivor_name], bound to the Blood.")
	return span_greentext("You managed to survive the events in [station_name()] as [survivor_name].")

/// the player's own character, masquerade and deeds, shown on their roundend report
/datum/controller/subsystem/ticker/proc/personal_darkpack_report(client/player_client)
	var/datum/mind/player_mind = roundend_client_mind(player_client)
	var/mob/living/body = roundend_body(player_mind?.current)
	if(!isliving(body))
		return ""

	var/list/parts = list("<br><br><b>Your Night in [CITY_NAME]</b>")

	var/datum/splat/main_splat = get_kindred_splat(body) || get_garou_splat(body) || (length(body.splats) ? body.splats[1] : null)
	var/lineage = body.get_clan()?.name || get_garou_splat(body)?.tribe?.name
	var/rank = (ishuman(body) && get_kindred_splat(body)) ? roundend_kindred_rank(body, player_mind) : main_splat?.name
	var/description = main_splat ? "\a [rank][lineage ? " of the [lineage]" : ""]" : "a mortal"
	var/portrait = roundend_portrait(player_mind, body)
	if(portrait)
		parts += "<style>[roundend_portrait_style(player_mind.roundend_portrait_id)]</style>"
	parts += "<br>You were [portrait][roundend_name(player_mind.name)], [description], the [player_mind.assigned_role.title]."

	if(get_kindred_splat(body))
		parts += "<br>Generation: [body.get_generation()]"
		var/datum/morality/path = get_morality_path(body)
		if(path)
			var/path_score = clamp(body.st_get_stat(STAT_MORALITY), 0, ROUNDEND_PATH_MAX)
			var/list/path_tiers = list(
				"The Beast has won. Nothing of who you were remains...",
				"Your [path.name] is all but lost, as the Beast stands at the threshold of the darkness, staring at what's left of your soul.",
				"Little of your [path.name] remains, and the Beast grows bolder every night.",
				"Your [path.name] frays at the edges as the creeping influence of the Beast encircles your wavering spirit.",
				"You walked your [path.name] tonight with only a few stumbles.",
				"You held fast to your [path.name], and the Beast was kept on a short leash.",
			)
			parts += "<br>Path: [path.name] ([path_score]/[ROUNDEND_PATH_MAX])"
			parts += roundend_tier_text(path_tiers, roundend_tier(path_score, ROUNDEND_PATH_MAX, length(path_tiers)))

	if(length(body.splats))
		var/secret = get_werewolf_splat(body) ? "Veil" : "Masquerade"
		var/list/masquerade_tiers = list(
			"You shattered the [secret] tonight, and the hunters are already on your trail...",
			"You walked a knife's edge tonight - one more breach, and the hunt will be called.",
			"Your carelessness drew eyes, and those who guard the [secret] will not forget.",
			"Rumors followed in your wake. Somewhere, someone has started taking notes...",
			"A slip or two, quickly smoothed over - few will remember it come morning.",
			"Not a single mortal suspected a thing. The [secret] was safe in your hands tonight.",
		)
		var/score = clamp(body.masquerade_score, 0, ROUNDEND_MASQUERADE_SCORE_MAX)
		var/tier = roundend_tier(score, ROUNDEND_MASQUERADE_SCORE_MAX, length(masquerade_tiers))
		var/dots = ""
		for(var/dot in 1 to ROUNDEND_MASQUERADE_SCORE_MAX)
			dots += (dot <= score) ? "&#9679;" : "&#9675;"
		parts += "<br>[secret]: [span_class("roundend_tier_[tier] roundend_dots", dots)] ([score]/[ROUNDEND_MASQUERADE_SCORE_MAX])"
		parts += roundend_tier_text(masquerade_tiers, tier)

	var/list/notes = list()
	if(get_kindred_splat(body))
		var/blood_drunk = LAZYACCESS(player_mind.round_stats, ROUND_STAT_BLOOD_DRUNK)
		notes += blood_drunk ? "You drank [blood_drunk] blood point\s from the kine tonight." : "You did not feed tonight."
	var/list/disciplines_used = LAZYACCESS(player_mind.round_stats, ROUND_STAT_DISCIPLINES_USED)
	var/favorite = roundend_top_key(disciplines_used)
	if(favorite)
		notes += "You used [favorite] [disciplines_used[favorite]] time\s."
	var/frenzies = LAZYACCESS(player_mind.round_stats, ROUND_STAT_FRENZIES)
	if(frenzies)
		notes += "The Beast slipped its leash [frenzies == 1 ? "once" : "[frenzies] times"] tonight."
	var/research_gained = LAZYACCESS(player_mind.round_stats, ROUND_STAT_RESEARCH_GAINED)
	if(research_gained && body.is_clan(/datum/subsplat/vampire_clan/tremere))
		notes += "You gathered [research_gained] research point\s of occult knowledge for the Pyramid."
	if(ismundane(body))
		var/breachers_witnessed = length(LAZYACCESS(player_mind.round_stats, ROUND_STAT_BREACHES_WITNESSED))
		notes += breachers_witnessed ? "You saw [breachers_witnessed] [breachers_witnessed == 1 ? "person" : "people"] do things no person should be able to do." : "You saw nothing out of the ordinary tonight. Or so you believe..."
	if(length(notes))
		parts += "<br><br><b>Your Deeds</b><br>[notes.Join("<br>")]"

	return "[parts.Join()]<br>"

#undef ROUNDEND_PATH_MAX
#undef ROUNDEND_MASQUERADE_SCORE_MAX
