/datum/job/vampire/mall_worker
	title = JOB_MALL_WORKER
	faction = FACTION_CITY
	total_positions = 2
	spawn_positions = 2
	supervisors = "the Mall Manager"
	config_tag = "JOB_MALL_WORKER"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/mall_worker

	display_order = JOB_DISPLAY_ORDER_MALL_WORKER
	departments_list = list(
		/datum/job_department/mall,
	)

	tgui_icon = FA_ICON_SHOP

	allowed_splats = list(SPLAT_KINDRED, SPLAT_GHOUL, SPLAT_KINFOLK, SPLAT_NONE)
	description = "You work at a ordinary and boring mall, there's nothing much to it."

	maximal_generation = 11
	maximum_immortal_age = 100
	minimum_masquerade = 0

/datum/outfit/job/vampire/mall_worker
	name = JOB_MALL_WORKER
	jobtype = /datum/job/vampire/mall_worker
	uniform = /obj/item/clothing/under/vampire/office
	shoes = /obj/item/clothing/shoes/vampire/sneakers
	l_pocket = /obj/item/smartphone/mall_worker
	r_pocket = /obj/item/vamp/keys/westfield
	backpack_contents = list(
		/obj/item/card/credit=1,
		/obj/item/flashlight/seclite=1,
	)
