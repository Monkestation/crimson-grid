/// whoever is alive and carrying the most occult artifacts
/datum/roundend_check/artifact_hoarder
	category = ROUNDEND_CATEGORY_OCCULT

/datum/roundend_check/artifact_hoarder/get_text()
	var/datum/mind/hoarder
	var/list/hoard
	for(var/datum/mind/player_mind as anything in roundend_player_minds())
		var/mob/living/body = player_mind.current
		if(!isliving(body) || body.stat == DEAD)
			continue
		var/list/artifacts = list()
		for(var/obj/item/occult_artifact/artifact in body.get_all_contents())
			artifacts += format_text((artifact.identified && artifact.true_name) || artifact.name)
		if(length(artifacts) > length(hoard))
			hoarder = player_mind
			hoard = artifacts
	if(!hoarder)
		return null
	return "[roundend_character(hoarder.current, hoarder.name, player_mind = hoarder)] ended the night hoarding [length(hoard)] occult artifact\s - [html_encode(english_list(hoard))]."
