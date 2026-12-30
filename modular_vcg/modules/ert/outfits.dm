// Firstly override DarkPack ERTs to use autolinked custom radios.

/datum/outfit/job/vampire/swat_lieutenant
	ears = /obj/item/radio/headset/darkpack/police/swat
	gloves = /obj/item/clothing/gloves/vampire/work // we love not leaving fingerprints on the evidence!
	head = /obj/item/clothing/head/vampire/darkpack_ert/swat_helmet
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/mp7 // Fixes joke loadout, why did they only get a deagle before?
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext = 6, // ERT should not run out of ammo easily.
		/obj/item/grenade/frag = 1,
		/obj/item/grenade/flashbang = 1,
		/obj/item/grenade/smokebomb = 1,
		/obj/item/storage/medkit/darkpack/ifak = 2, // 2 IFAKs, it's an ERT.
		/obj/item/storage/box/handcuffs = 2, // 2 cuffs, come on.
		/obj/item/darkpack/lockpick = 1, // do not get defeated by one door
		)

/datum/outfit/job/vampire/swat_medic
	ears = /obj/item/radio/headset/darkpack/police/swat
	gloves = /obj/item/clothing/gloves/vampire/work
	suit = /obj/item/clothing/suit/vampire/darkpack_ert/swat_armor
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext = 6,
		/obj/item/storage/medkit/darkpack/doctor = 1,
		/obj/item/storage/medkit/darkpack/combat = 1,
		/obj/item/storage/medkit/darkpack/burn = 1,
		/obj/item/storage/medkit/darkpack/brute = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/restraints/handcuffs = 2,
		/obj/item/darkpack/lockpick = 1,
		)

/datum/outfit/job/vampire/swat_rifleman
	ears = /obj/item/radio/headset/darkpack/police/swat
	gloves = /obj/item/clothing/gloves/vampire/work
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack556 = 6, // AR-15 is fine, but only had 2 spare mags before? Really?
		/obj/item/grenade/frag = 1,
		/obj/item/grenade/flashbang = 1,
		/obj/item/grenade/smokebomb = 1,
		/obj/item/storage/medkit/darkpack/ifak = 2,
		/obj/item/restraints/handcuffs = 2,
		/obj/item/darkpack/lockpick = 1,
		)

/datum/outfit/job/vampire/swat_negotiator
	ears = /obj/item/radio/headset/darkpack/police/swat
	gloves = /obj/item/clothing/gloves/vampire/work
	head = /obj/item/clothing/head/vampire/darkpack_ert/swat_helmet
	suit = /obj/item/clothing/suit/vampire/darkpack_ert/swat_armor
	backpack_contents = list(
		/obj/item/stack/dollar/thousand = 1,
		/obj/item/ammo_box/magazine/vamp762x51PSG1 = 4, // autosniper is a bit dumb honestly, should probably be military battle rifle. oh well.
		/obj/item/reagent_containers/cup/glass/coffee/vampire = 1,
		/obj/item/food/cookie = 1, // cookies but no milk. these are gonna be some hard negotiations.
		/obj/item/megaphone = 1,
		/obj/item/flashlight/seclite = 1,
		/obj/item/storage/medkit/darkpack/ifak = 2, // give them meds ffs!!
		/obj/item/restraints/handcuffs = 2,
		/obj/item/darkpack/lockpick = 1,
		)

/datum/outfit/job/vampire/fbi_lieutenant
	ears = /obj/item/radio/headset/darkpack/police/swat/fbihrt
	gloves = /obj/item/clothing/gloves/vampire/investigator
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext = 6,
		/obj/item/grenade/frag = 1,
		/obj/item/grenade/flashbang = 1,
		/obj/item/grenade/smokebomb = 1,
		/obj/item/storage/medkit/darkpack/ifak = 2,
		/obj/item/storage/box/handcuffs = 2,
		/obj/item/darkpack/lockpick = 1,
		)

/datum/outfit/job/vampire/fbi_medic
	ears = /obj/item/radio/headset/darkpack/police/swat/fbihrt
	gloves = /obj/item/clothing/gloves/vampire/investigator
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext = 6,
		/obj/item/storage/medkit/darkpack/doctor = 1,
		/obj/item/storage/medkit/darkpack/combat = 1,
		/obj/item/storage/medkit/darkpack/burn = 1,
		/obj/item/storage/medkit/darkpack/brute = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/restraints/handcuffs = 2,
		/obj/item/darkpack/lockpick = 1,
		)

/datum/outfit/job/vampire/fbi_rifleman
	ears = /obj/item/radio/headset/darkpack/police/swat/fbihrt
	gloves = /obj/item/clothing/gloves/vampire/investigator
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext = 6,
		/obj/item/grenade/frag = 1,
		/obj/item/grenade/flashbang = 1,
		/obj/item/grenade/smokebomb = 1,
		/obj/item/storage/medkit/darkpack/ifak = 2,
		/obj/item/restraints/handcuffs = 2,
		/obj/item/darkpack/lockpick = 1,
		)

/datum/outfit/job/vampire/fbi_marksman
	ears = /obj/item/radio/headset/darkpack/police/swat/fbihrt
	gloves = /obj/item/clothing/gloves/vampire/investigator
	backpack_contents = list(
		/obj/item/binoculars = 1,
		/obj/item/ammo_box/darkpack/c762x51mm = 1,
		/obj/item/ammo_box/magazine/vamp762x51PSG1 = 4,
		/obj/item/flashlight/seclite = 1,
		/obj/item/storage/medkit/darkpack/ifak = 2,
		/obj/item/restraints/handcuffs = 2,
		/obj/item/darkpack/lockpick = 1,
		)

/datum/outfit/job/vampire/ert/pentex
	ears = /obj/item/radio/headset/darkpack/pmc/firstteam

/datum/outfit/job/vampire/ert/pentex_budget
	ears = /obj/item/radio/headset/darkpack/pmc/firstteam

/datum/outfit/job/vampire/sad
	name = "SAD Operative"
	ears = /obj/item/radio/headset/darkpack/police/swat/sad
	mask = /obj/item/clothing/mask/gas/darkpack/military
	uniform = /obj/item/clothing/under/vampire/police/fbi/utility
	gloves = /obj/item/clothing/gloves/vampire/investigator
	l_pocket = /obj/item/vamp/keys/police/federal
	r_pocket = /obj/item/reagent_containers/hypospray/medipen/flubuster
	suit_store = /obj/item/flashlight/seclite
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	belt = /obj/item/storage/belt/police/swat/full
	suit = /obj/item/clothing/suit/vampire/darkpack_ert/swat_armor/fbi
	head = /obj/item/clothing/head/vampire/darkpack_ert/swat_helmet/fbi
	id = /obj/item/card/swat
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/mp7/sad
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api = 6,
		/obj/item/gun/ballistic/automatic/pistol/darkpack/glock21 = 1,
		/obj/item/ammo_box/magazine/glock45acp/silver = 1,
		/obj/item/ammo_box/magazine/glock45acp/wp = 2,
		/obj/item/grenade/frag = 2,
		/obj/item/storage/medkit/darkpack/ifak = 2,
		/obj/item/restraints/handcuffs = 2, // just in case crowd control is needed.
		/obj/item/darkpack/lockpick = 1,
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
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/restraints/handcuffs = 2,
		)

/datum/outfit/job/vampire/sad/breacher
	name = "SAD Breacher"
	r_hand = /obj/item/gun/ballistic/shotgun/spas12/fullstock
	backpack_contents = list(
		/obj/item/gun/ballistic/automatic/darkpack/mp7/sad = 1,
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api = 2,
		/obj/item/ammo_box/darkpack/c12g/buck/silver = 1,
		/obj/item/ammo_box/darkpack/c12g/buck/incendiary = 1,
		/obj/item/grenade/c4 = 2,
		/obj/item/storage/medkit/darkpack/ifak = 2,
		/obj/item/restraints/handcuffs = 2,
		)

/datum/outfit/job/vampire/sad/lieutenant
	name = "SAD Lieutenant"
	id = /obj/item/card/lieutenant
	backpack_contents = list( //  wtf? don't bother with ammo boxes, add more mags!
		/obj/item/ammo_box/magazine/darkpack/c46pdw/ext/silver_api = 6,
		/obj/item/gun/ballistic/automatic/pistol/darkpack/glock21 = 1,
		/obj/item/ammo_box/magazine/glock45acp/silver = 2,
		/obj/item/ammo_box/magazine/glock45acp/wp = 2,
		/obj/item/storage/medkit/darkpack/ifak = 2,
		/obj/item/restraints/handcuffs = 2,
		)

/datum/outfit/job/vampire/trans_am
	name = "TransAM Security Backup"
	ears = /obj/item/radio/headset/darkpack/transam
	uniform = /obj/item/clothing/under/vampire/turtleneck_red
	gloves = /obj/item/clothing/gloves/vampire/work
	l_pocket = /obj/item/vamp/keys/camarilla
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	belt = /obj/item/melee/baton/vamp
	suit = /obj/item/clothing/suit/vampire/vest
	suit_store = /obj/item/flashlight/seclite
	head = /obj/item/clothing/head/beret/black
	id = /obj/item/card/camarilla/ert
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/mp5
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack9mp5 = 3,
		/obj/item/ammo_box/darkpack/c9mm = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		)

/datum/outfit/job/vampire/trans_am/leader
	name = "TransAM Security Backup Lead"
	head = /obj/item/clothing/head/vampire/helmet
	id = /obj/item/card/sheriff/ert
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/ar15
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack556 = 3,
		/obj/item/ammo_box/darkpack/c556 = 2,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		)

/datum/outfit/job/vampire/trans_am/elite
	name = "TransAM Elite Security"
	mask = /obj/item/clothing/mask/vampire/balaclava
	belt = /obj/item/storage/belt/sheath/vamp/rapier
	suit = /obj/item/clothing/suit/vampire/darkpack_ert/swat_armor/mercenary
	head = /obj/item/clothing/head/vampire/darkpack_ert/swat_helmet/mercenary
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/hk51
	backpack_contents = list(
		/obj/item/ammo_box/magazine/darkpack762x51fal/hk51 = 3,
		/obj/item/ammo_box/darkpack/c762x51mm = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/masquerade_contract = 1,
		/obj/item/vampire_stake = 2,
		/obj/item/reagent_containers/blood/vitae = 3,
		)

/datum/outfit/job/vampire/trans_am/elite/leader
	name = "TransAM Elite Security Lead"
	id = /obj/item/card/sheriff/ert

/datum/outfit/job/vampire/blackwatch
	name = "Blackwatch Mercenary"
	glasses = /obj/item/clothing/glasses/vampire/sun
	mask = /obj/item/clothing/mask/vampire/balaclava
	uniform = /obj/item/clothing/under/vampire/turtleneck_black
	gloves = /obj/item/clothing/gloves/vampire/work
	suit_store = /obj/item/storage/belt/holster/detective/darkpack/m1911
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	suit = /obj/item/clothing/suit/vampire/darkpack_ert/swat_armor/mercenary
	head = /obj/item/clothing/head/vampire/darkpack_ert/swat_helmet/mercenary
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/ar15
	backpack_contents = list(
		/obj/item/claymore/machete = 1,
		/obj/item/ammo_box/magazine/darkpack556 = 5,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/grenade/frag = 1,
		)

/datum/outfit/job/vampire/blackwatch/leader
	name = "Blackwatch Lieutenant"
	head = /obj/item/clothing/head/beret/black
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/aug
	backpack_contents = list(
		/obj/item/claymore/machete = 1,
		/obj/item/ammo_box/magazine/darkpackaug = 3,
		/obj/item/ammo_box/darkpack/c556 = 2,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		)

/datum/outfit/job/vampire/hunter
	name = "Hunter"
	id = /obj/item/card/hunter
	head = /obj/item/clothing/head/vampire/cowboy
	uniform = /obj/item/clothing/under/vampire/brujah
	gloves = /obj/item/clothing/gloves/vampire/leather
	suit = /obj/item/clothing/suit/vampire/trench/alt/armored
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	glasses = /obj/item/clothing/glasses/vampire/sun
	l_pocket = /obj/item/vamp/keys/camarilla
	backpack_contents = list(
		/obj/item/vampire_stake=1,
		/obj/item/intel_report=1,
		/obj/item/vampirebook/bible=1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/gun/ballistic/shotgun/vampire/sawnoff = 1,
		/obj/item/claymore/machete = 1,
		/obj/item/ammo_box/darkpack/c12g/buck = 1,
		)

/datum/outfit/job/vampire/hunter/pre_equip(mob/living/carbon/human/H)
	. = ..()
	if(H.mind)
		H.mind.set_holy_role(HOLY_ROLE_PRIEST)

/datum/outfit/job/vampire/hunter/leader
	name = "Lead Hunter"
	belt = /obj/item/storage/belt/holster/detective/darkpack/m1911
	suit = /obj/item/clothing/suit/vampire/vest/medieval
	head = /obj/item/clothing/head/vampire/helmet/spain

/datum/outfit/job/vampire/hunter/reinforcement_rifleman
	name = "Hunter Rifleman"
	suit = /obj/item/clothing/suit/armor/riot/knight
	belt = /obj/item/storage/belt/holster/detective/darkpack/m1911
	head = /obj/item/clothing/head/helmet/knight
	r_hand = /obj/item/gun/ballistic/automatic/darkpack/fal/automatic
	backpack_contents = list(
		/obj/item/vampire_stake = 1,
		/obj/item/intel_report = 1,
		/obj/item/vampirebook/bible = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/claymore/machete = 1,
		/obj/item/ammo_box/darkpack/c762x51mm = 1,
		/obj/item/ammo_box/magazine/darkpack762x51fal = 3,
		)

/datum/outfit/job/vampire/hunter/reinforcement_swordsman
	name = "Hunter Swordsman"
	suit = /obj/item/clothing/suit/armor/riot/knight/blue
	belt = /obj/item/storage/belt/sheath/vamp/sabre
	head = /obj/item/clothing/head/helmet/knight/blue
	l_hand = /obj/item/shield/kite
	backpack_contents = list(
		/obj/item/vampire_stake = 1,
		/obj/item/intel_report = 1,
		/obj/item/vampirebook/bible = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/gun/ballistic/revolver/darkpack/magnum = 1,
		/obj/item/ammo_box/darkpack/c44 = 1,
		)

/datum/outfit/job/vampire/hunter/flamethrower
	name = "Hunter Flamethrower"
	suit = /obj/item/clothing/suit/armor/riot/knight/red
	belt = /obj/item/storage/belt/holster/detective/darkpack/m1911
	head = /obj/item/clothing/head/helmet/knight/red
	r_hand = /obj/item/liquid_flamethrower
	backpack_contents = list(
		/obj/item/vampire_stake = 1,
		/obj/item/intel_report = 1,
		/obj/item/vampirebook/bible = 1,
		/obj/item/storage/medkit/darkpack/ifak = 1,
		/obj/item/claymore/machete = 1,
		/obj/item/ammo_box/darkpack/c45acp = 1,
		/obj/item/gas_can = 1,
		/obj/item/extinguisher/mini = 1,
		)

/datum/outfit/job/vampire/hunter/reinforcement_rifleman/leader
	name = "Hunter Squad Leader"
	suit = /obj/item/clothing/suit/armor/riot/knight/yellow
	head = /obj/item/clothing/head/helmet/knight/yellow
