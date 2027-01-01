/datum/quirk/darkpack/pierced_veil
	name = "Pierced Veil"
	// A little unsure who to do the logic on the social roll rn.
	desc = {"Unlike most Fera, your Crinos form does not trigger the Delirium in mortals.
			This makes you particularly vulnerable to werewolf hunters, who may find it less
			difficult to pursue you back to your caern, putting the members of your sept in
			considerable danger."}
	ttrpg_sources = list(/datum/source_book/wta20 = 484)
	value = -3
	mob_trait = TRAIT_PIERCED_VEIL
	icon = FA_ICON_MASKS_THEATER
	allowed_splats = SPLAT_SHIFTERS
	quirk_flags = QUIRK_HIDE_FROM_SCAN //CRIMSON GRID EDIT ADD | PR: MAKE MEDICAL RECORDS NOT MASQ BREACHY | CHANGE: ADDED THIS TO PREVENT IT FROM BEING SEEN IN COMS
