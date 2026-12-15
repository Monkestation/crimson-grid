/datum/job/vampire/guardian
	total_positions = 5
	spawn_positions = 5
	allowed_auspice = list(AUSPICE_RAGABASH, AUSPICE_THEURGE, AUSPICE_PHILODOX, AUSPICE_AHROUN, AUSPICE_GALLIARD)

/datum/outfit/job/vampire/guardian
	id = /obj/item/card/police/ranger
	ears = /obj/item/radio/headset/darkpack/nps_rangers
	uniform = /obj/item/clothing/under/vampire/turtleneck_black/ranger
	suit = /obj/item/clothing/suit/vampire/vest/police/ranger
	belt = /obj/item/storage/belt/security/police
	r_pocket = /obj/item/vamp/keys/nps
	backpack_contents = list(/obj/item/card/credit=1, /obj/item/ammo_box/darkpack/c9mm = 1, /obj/item/ammo_box/magazine/glock9mm = 2, /obj/item/storage/medkit/darkpack/ifak=1)

// Create a specific loadout for Umbra NPC corpses, otherwise they spawn with linked Ranger radios and phones. Matches DarkPack outfit minus specific job items (ID, etc)
/obj/effect/mob_spawn/corpse/human/garou
	outfit = /datum/outfit/umbra_garou_corpse
	outfit_override = null // needed to stop old override applying

/datum/outfit/umbra_garou_corpse
	name = "Umbra Garou Corpse"
	uniform = /obj/item/clothing/under/vampire/biker
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	head = /obj/item/clothing/head/vampire/baseballcap
	gloves = /obj/item/clothing/gloves/vampire/leather
	suit = /obj/item/clothing/suit/vampire/jacket
	r_pocket = /obj/item/stack/dollar/rand
