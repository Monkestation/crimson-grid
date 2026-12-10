/datum/job/vampire/police_sergeant
	title = JOB_POLICE_SERGEANT
	faction = FACTION_CITY
	total_positions = 2
	spawn_positions = 2
	supervisors = SUPERVISOR_POLICE_CAPTAIN
	config_tag = "POLICE_SERGEANT"
	outfit = /datum/outfit/job/vampire/police_sergeant
	job_flags = CITY_JOB_FLAGS
	desensitized_base = DESENSITIZED_THRESHOLD // CRIMSON EDIT ADDITION - JOB MOOD
	display_order = JOB_DISPLAY_ORDER_POLICE_SERGEANT
	exp_requirements = EXP_REQ_MINOR
	departments_list = list(
		/datum/job_department/police,
	)

	alt_titles = list(
		"Police Sergeant",
		"Police Supervisor",
		"Training Officer",
		"Detective",
	)

	tgui_icon = FA_ICON_SHIELD

	allowed_splats = list(SPLAT_GHOUL, SPLAT_NONE)

	description = "Enforce the law. Keep the officers in line. Follow what the Captain says."
	minimum_masquerade = 0

	known_contacts = list(
		JOB_POLICE_CAPTAIN,
		JOB_EMERGENCY_DISPATCHER
	)

// CRIMSON GRID EDIT START - Security console and records
/datum/job/vampire/police_sergeant/after_spawn(mob/living/spawned, client/player_client)
	. = ..()
	spawned.add_mob_memory(/datum/memory/key/police_login)
// CRIMSON GRID END

/datum/job/vampire/police_sergeant/after_spawn(mob/living/spawned, client/player_client)
	. = ..()
	spawned.add_mob_memory(/datum/memory/key/police_login)

/datum/outfit/job/vampire/police_sergeant
	name = JOB_POLICE_SERGEANT
	jobtype = /datum/job/vampire/police_sergeant

	ears = /obj/item/radio/headset/darkpack/police
	uniform = /obj/item/clothing/under/vampire/police
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	suit = /obj/item/clothing/suit/vampire/vest/police/sergeant
	belt = /obj/item/storage/belt/holster/detective/darkpack/officer
	id = /obj/item/card/police/sergeant
	l_pocket = /obj/item/smartphone/police_sergeant
	r_pocket = /obj/item/storage/wallet/darkpack
	backpack_contents = list(/obj/item/ammo_box/darkpack/c9mm = 1, /obj/item/restraints/handcuffs = 1, /obj/item/melee/baton/vamp = 1, /obj/item/storage/medkit/darkpack/ifak = 1, /obj/item/bodycam_upgrade = 1)
	wallet_contents = list(
		/obj/item/vamp/keys/police/secure,
		/obj/item/card/credit = 1
	)

/datum/outfit/job/vampire/police_sergeant/post_equip(mob/living/carbon/human/H)
	..()
	H.ignores_warrant = TRUE
