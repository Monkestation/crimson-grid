// W20 p. 476
/datum/quirk/darkpack/untamable
	name = "Untamable"
	desc = {"You are a wild soul who has never bent to the leash. You are
			immune to vampiric Domination (but not emotional manipulations
			via Presence)"}
		// Change this line when we add these gifts.
		// You are immune to vampiric Domination (but not emotional manipulations via Presence) and these Gifts will not work on you: Roll Over, Obedience, and Mastery."}
	ttrpg_sources = list(/datum/source_book/wta20 = 476)
	value = 5
	mob_trait = TRAIT_MERIT_UNTAMABLE
	icon = FA_ICON_SHIELD_DOG
	allowed_splats = SPLAT_SHIFTERS
