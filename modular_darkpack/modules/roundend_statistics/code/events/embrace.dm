/datum/roundend_event/embrace
	category = ROUNDEND_CATEGORY_EMBRACES
	max_shown = 3
	/// the sire, with their clan
	var/sire
	/// the childe - no clan needed, its always the sire's
	var/childe

/datum/roundend_event/embrace/New(mob/living/sire, mob/living/childe)
	. = ..()
	src.sire = roundend_character(sire)
	src.childe = roundend_character(childe, show_clan = FALSE)

/datum/roundend_event/embrace/get_text()
	return "[sire] gave the Embrace to [childe]."

/datum/roundend_event/embrace/get_overflow_text(count)
	return "[count] mortals were dragged into the ranks of the Damned tonight, among them:"
