/datum/job/vampire/mall_specialist
	title = JOB_MALL_SPECIALIST
	faction = FACTION_CITY
	total_positions = 4
	spawn_positions = 4
	supervisors = "the Mall Investor"
	config_tag = "JOB_MALL_SPECIALIST"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/mall_specialist

	display_order = JOB_DISPLAY_ORDER_MALL_SPECIALIST
	departments_list = list(
		/datum/job_department/mall,
	)

	tgui_icon = FA_ICON_SHOP

	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_TZIMISCE)

	desensitized_base = DESENSITIZED_THRESHOLD
	description = "You are a specialist employed by Westfield Mall on biological matters."

	maximal_generation = 9
	maximum_immortal_age = 200
	minimum_masquerade = 3

/datum/outfit/job/vampire/mall_specialist
	name = JOB_MALL_SPECIALIST
	jobtype = /datum/job/vampire/mall_specialist
	uniform = /obj/item/clothing/under/vampire/office
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	l_pocket = /obj/item/smartphone/mall_specialist
	r_pocket = /obj/item/vamp/keys/westfield/malleable
	backpack_contents = list(
		/obj/item/card/credit=1,
		/obj/item/flashlight/seclite=1,
		/obj/item/knife/vamp = 1,
		/obj/item/reagent_containers/blood = 1,
	)
