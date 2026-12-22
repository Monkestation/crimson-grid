/datum/job/vampire/mall_specialist
	title = JOB_MALL_SPECIALIST
	faction = FACTION_CITY
	total_positions = 5
	spawn_positions = 5
	supervisors = "the Mall Manager, and Mall Owner"
	config_tag = "JOB_MALL_SPECIALIST"
	job_flags = CITY_JOB_FLAGS
	maximal_generation = 11
	maximum_immortal_age = 100
	minimum_masquerade = 0
	alt_titles = list(
		JOB_MALL_SPECIALIST,
		"Hair Stylist",
		"Salesman",
		"Maintenance Worker",
		"Mall Assistant",
		"Mall Mascot",
	)
	outfit = /datum/outfit/job/vampire/mall_specialist

	display_order = JOB_DISPLAY_ORDER_MALL_SPECIALIST
	departments_list = list(
		/datum/job_department/mall,
	)

	tgui_icon = FA_ICON_SHOP

	description = "You are a specialist employee employed by Westfield Mall."

	maximal_generation = 9
	maximum_immortal_age = 200
	minimum_masquerade = 3

/datum/outfit/job/vampire/mall_specialist
	name = JOB_MALL_SPECIALIST
	jobtype = /datum/job/vampire/mall_specialist
	uniform = /obj/item/clothing/under/vampire/office
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	l_pocket = /obj/item/smartphone/mall_specialist
	r_pocket = /obj/item/vamp/keys/westfield
	backpack_contents = list(
		/obj/item/card/credit=1,
	)
