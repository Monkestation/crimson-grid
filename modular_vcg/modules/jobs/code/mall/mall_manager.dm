/datum/job/vampire/mall_manager
	title = JOB_MALL_MANAGER
	faction = FACTION_CITY
	total_positions = 1
	spawn_positions = 1
	supervisors = "The Mall Owner"
	config_tag = "JOB_MALL_MANAGER"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/mall_manager

	display_order = JOB_DISPLAY_ORDER_MALL_MANAGER
	departments_list = list(
		/datum/job_department/mall,
	)

	tgui_icon = FA_ICON_KEY
	allowed_splats = list(SPLAT_GHOUL)
	description = "You manage the mall on behalf of the owner."

/datum/outfit/job/vampire/mall_manager
	name = JOB_MALL_MANAGER
	jobtype = /datum/job/vampire/mall_manager
	uniform = /obj/item/clothing/under/vampire/suit
	shoes = /obj/item/clothing/shoes/vampire/sneakers
	id = /obj/item/card/mall
	l_pocket = /obj/item/smartphone/mall_manager
	r_pocket = /obj/item/vamp/keys/westfield
	backpack_contents = list(
		/obj/item/card/credit/rich = 1,
	)
