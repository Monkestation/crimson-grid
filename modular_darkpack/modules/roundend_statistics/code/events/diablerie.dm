/// diablerie where the diablerist devoured their victim
/datum/roundend_event/diablerie
	category = ROUNDEND_CATEGORY_DIABLERIE
	css_class = "roundend_diablerie"
	/// the kindred who committed the amaranth
	var/diablerist
	/// the kindred whose soul got drunk
	var/victim

/datum/roundend_event/diablerie/New(mob/living/diablerist, mob/living/victim)
	. = ..()
	src.diablerist = roundend_character(diablerist)
	src.victim = roundend_character(victim)

/datum/roundend_event/diablerie/get_text()
	return "[diablerist] committed the Amaranth upon [victim], drinking their heart's blood and devouring their soul, as black veins crept through their body."

/// diablerie where the victim's soul took over the diablerist's body
/datum/roundend_event/diablerie/overtaken

/datum/roundend_event/diablerie/overtaken/get_text()
	return "[diablerist] dared the Amaranth upon [victim], but the soul of [victim] proved the stronger - and now walks the night in stolen flesh..."

/// diablerie where the victim's soul won but had no mind to take the body, so the diablerist just dies
/datum/roundend_event/diablerie/destroyed

/datum/roundend_event/diablerie/destroyed/get_text()
	return "[diablerist] dared the Amaranth upon [victim], but the soul of [victim] proved the stronger - and tore the diablerist apart from within."
