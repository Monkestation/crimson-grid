// Crimson Grid Addition: Modularized Crimson Grid file for Caerns and other Garou Related Zones

/area/vtm/interior/wyld/caern/external
	name = "Forest Caern Exterior"
	icon_state = "cog_caern"
	music_index = MUSIC_CAERN
	zone_type = ZONE_ELYSIUM
	gauntlet_rating = 5
	outdoors = TRUE

/area/vtm/interior/wyrm_corrupted/bawn
	name = "Wyrm Corruption Bawn"

/area/vtm/interior/wyrm_corrupted/bawn/LateInitialize()
	. = ..()
	AddComponent(/datum/component/bawn_area, /obj/structure/werewolf_totem/generic/wyrm)
