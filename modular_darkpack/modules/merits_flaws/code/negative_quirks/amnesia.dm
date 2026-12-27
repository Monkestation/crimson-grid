/datum/quirk/darkpack/amnesia
	name = "Amnesia"
	desc = {"You are unable to remember anything about your past, yourself or your family (mortal or vampiric),
			though your past may come back to haunt you. You find it hard to remember even your own name, and
			all of the most major details of your memory are permanently gone. This is a roleplay trait that
			has no bearing on gameplay, by taking it, your character is expected to roleplay their amnesia."}
	value = -1 // -2 in tabletop, but lets be real
	gain_text = span_notice("You forget everything about yourself and your past.")
	lose_text = span_notice("Oh, I remember now.")
	icon = FA_ICON_BRAIN
	failure_message = "Oh, I remember now."
	ttrpg_sources = list(
		/datum/source_book/vtm20 = 486,
		/datum/source_book/wta20 = 477,
		)
	roleplay_only = TRUE
