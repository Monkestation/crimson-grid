/obj/item/ammo_box/darkpack/c46pdw/silver_api
	name = "ammo box (4.6mm Silver AP-I)"
	ammo_type = /obj/item/ammo_casing/vampire/c46pdw/silver_api

/obj/item/ammo_casing/vampire/c46pdw/silver_api
	name = "4.6mm Silver AP-I round"
	desc = "A silver 4.6mm armor piercing incendiary round. Guaranteed to kill any and all monsters."
	projectile_type = /obj/projectile/bullet/darkpack/vamp46mm/silver_api

/obj/projectile/bullet/darkpack/vamp46mm/silver_api
	damage_type = BURN
	damage = 25
	armour_penetration = 50

/obj/projectile/bullet/darkpack/vamp46mm/silver_api/on_hit(atom/target, blocked = 0, pierce_hit)
	. = ..()
	fera_silver_damage(target, 1) // this is psuedo deathsquad level ammo so block check isn't needed

/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api
	name = "4.6mm MP7 extended magazine (Silver AP-I)"
	ammo_type = /obj/item/ammo_casing/vampire/c46pdw/silver_api

/obj/item/ammo_box/magazine/glock45acp/wp
	name = "automatic pistol magazine (.45 ACP WP)"
	ammo_type = /obj/item/ammo_casing/vampire/c45acp/wp

/obj/item/ammo_box/magazine/glock45acp/silver
	name = "automatic pistol magazine (.45 ACP Silver)"
	ammo_type = /obj/item/ammo_casing/vampire/c45acp/silver


/datum/outfit/job/vampire/sad
	name = "SAD Operative"
	ears = /obj/item/radio/headset/darkpack/police
	mask = /obj/item/clothing/mask/gas/darkpack/military
	uniform = /obj/item/clothing/under/vampire/police/fbi/utility
	gloves = /obj/item/clothing/gloves/fingerless
	l_pocket = /obj/item/vamp/keys/police/federal
	suit_store = /obj/item/flashlight/seclite
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	belt = /obj/item/storage/belt/police/swat/full
	suit = /obj/item/clothing/suit/vampire/darkpack_ert/swat_armor/fbi
	head = /obj/item/clothing/head/vampire/darkpack_ert/swat_helmet/fbi
	id = /obj/item/card/swat
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/mp7
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api = 4,
		/obj/item/gun/ballistic/automatic/pistol/darkpack/glock21 = 1,
		/obj/item/ammo_box/magazine/glock45acp/silver = 1,
		/obj/item/ammo_box/magazine/glock45acp/wp = 2,
		/obj/item/grenade/frag = 2,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		)

/datum/outfit/job/vampire/sad/medic
	name = "SAD Field Medic"
	id = /obj/item/card/first_aid
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api = 1,
		/obj/item/gun/ballistic/automatic/pistol/darkpack/glock21 = 1,
		/obj/item/ammo_box/magazine/glock45acp/silver = 1,
		/obj/item/ammo_box/magazine/glock45acp/wp = 1,
		/obj/item/storage/medkit/darkpack/combat = 1,
		/obj/item/storage/medkit/darkpack/burn = 1,
		/obj/item/storage/medkit/darkpack/brute = 1,
		)

/datum/outfit/job/vampire/sad/lieutenant
	name = "SAD Lieutenant"
	id = /obj/item/card/lieutenant
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api = 1,
		/obj/item/gun/ballistic/automatic/pistol/darkpack/glock21 = 1,
		/obj/item/ammo_box/magazine/glock45acp/silver = 1,
		/obj/item/ammo_box/magazine/glock45acp/wp = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/ammo_box/darkpack/c46pdw/silver_api = 2,
		/obj/item/ammo_box/darkpack/c45acp/wp = 1,
		/obj/item/ammo_box/darkpack/c45acp/silver = 1,
		)

/datum/outfit/job/vampire/generic_hunter
	name = "Hunter"

	id = /obj/item/card/hunter
	head = /obj/item/clothing/head/vampire/cowboy
	uniform = /obj/item/clothing/under/vampire/brujah
	gloves = /obj/item/clothing/gloves/vampire/leather
	suit = /obj/item/clothing/suit/vampire/trench/alt/armored
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	glasses = /obj/item/clothing/glasses/vampire/sun
	backpack_contents = list(/obj/item/vampire_stake=2, /obj/item/intel_report=1, /obj/item/vampirebook/bible=1, /obj/item/masquerade_contract=1, /obj/item/card/credit=1)

/datum/outfit/job/vampire/generic_hunter/pre_equip(mob/living/carbon/human/H)
	. = ..()
	if(H.mind)
		H.mind.set_holy_role(HOLY_ROLE_PRIEST)

/datum/outfit/job/vampire/generic_hunter/post_equip(mob/living/carbon/human/H)
	. = ..()
	H.grant_language(/datum/language/latin, source = "job")

