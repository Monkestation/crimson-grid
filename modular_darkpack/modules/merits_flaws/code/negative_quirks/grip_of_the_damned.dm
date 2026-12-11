/datum/quirk/darkpack/grip_of_the_damned
	name = "Grip of the Damned"
	desc = {"There is no ecstasy in your Embrace — only terror and pain. Mortals upon whom
			you feed struggle and shriek while you attempt to feed."}
	ttrpg_sources = list(/datum/source_book/vtm20 = 495)
	icon = FA_ICON_DRUMSTICK_BITE
	value = -4
	allowed_splats = list(SPLAT_KINDRED)
	excluded_clans = list(VAMPIRE_CLAN_GIOVANNI)
	mob_trait = TRAIT_PAINFUL_VAMPIRE_KISS
	quirk_flags = QUIRK_HIDE_FROM_SCAN //CRIMSON GRID EDIT ADD | PR: MAKE MEDICAL RECORDS NOT MASQ BREACHY | CHANGE: ADDED THIS TO PREVENT IT FROM BEING SEEN IN COMS
