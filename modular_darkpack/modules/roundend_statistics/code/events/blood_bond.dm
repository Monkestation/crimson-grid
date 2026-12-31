/datum/roundend_event/blood_bond
	category = ROUNDEND_CATEGORY_BLOOD
	max_shown = 1
	/// whoever drank
	var/thrall
	/// whoever's vitae got drunk
	var/regnant

/datum/roundend_event/blood_bond/New(mob/living/thrall, mob/living/regnant)
	. = ..()
	src.thrall = roundend_character(thrall)
	src.regnant = roundend_character(regnant)

/datum/roundend_event/blood_bond/get_text()
	return "[thrall] drank the vitae of [regnant], and took one more step down the road to thralldom."

/datum/roundend_event/blood_bond/get_overflow_text(count)
	return "[count] blood bonds were forged in [CITY_NAME] tonight, among them:"
