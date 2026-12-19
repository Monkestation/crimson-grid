/datum/roundend_event/ert
	category = ROUNDEND_CATEGORY_RESPONSE_TEAMS
	/// line shown for the team, from the ert template
	var/text
	/// color of the line, from the ert template
	var/color

/datum/roundend_event/ert/New(datum/ert/ert_template)
	. = ..()
	text = ert_template.roundend_text
	color = ert_template.roundend_color

/datum/roundend_event/ert/get_text()
	return "<span style='color:[color];'><b>[text]</b></span>"
