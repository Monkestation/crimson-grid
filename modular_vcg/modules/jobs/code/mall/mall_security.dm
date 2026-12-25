/datum/job/vampire/mall_security
	title = JOB_MALL_SECURITY
	faction = FACTION_CITY
	total_positions = 4
	spawn_positions = 4
	supervisors = "the Mall Manager, and Mall Owner"
	config_tag = "JOB_MALL_SECURITY"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/mall_security

	display_order = JOB_DISPLAY_ORDER_MALL_SECURITY
	departments_list = list(
		/datum/job_department/mall,
	)

	tgui_icon = FA_ICON_SHIELD

	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_TZIMISCE)

	maximal_generation = 9
	maximum_immortal_age = 200
	minimum_masquerade = 3
	desensitized_base = DESENSITIZED_THRESHOLD
	description = "You are a normal mall security, or that's what people think, your main task is to assist the Mall Owner"

/datum/outfit/job/vampire/mall_security
	name = JOB_MALL_SECURITY
	jobtype = /datum/job/vampire/mall_security
	uniform = /obj/item/clothing/under/vampire/guard
	shoes = /obj/item/clothing/shoes/vampire/sneakers
	gloves = /obj/item/clothing/gloves/vampire/work
	suit = /obj/item/clothing/suit/vampire/vest
	belt = /obj/item/melee/baton/vamp
	id = /obj/item/card/mall
	l_pocket = /obj/item/smartphone/mall_security
	r_pocket = /obj/item/vamp/keys/westfield/tzim
	backpack_contents = list(
		/obj/item/card/credit = 1,
		/obj/item/flashlight/seclite = 1,
		/obj/item/gun/ballistic/automatic/pistol/darkpack/m1911 = 1,
		/obj/item/ammo_box/magazine/darkpack45acp = 1,
		/obj/item/knife/vamp = 1,
		/obj/item/reagent_containers/blood = 1,
	)
