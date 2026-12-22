/datum/job/vampire/mall_investor
	title = JOB_MALL_INVESTOR
	faction = FACTION_CITY
	total_positions = 1
	spawn_positions = 1
	supervisors = "the Mall Manager and Owner, atleast on paper."
	config_tag = "JOB_MALL_INVESTOR"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/mall_investor

	display_order = JOB_DISPLAY_ORDER_MALL_INVESTOR
	departments_list = list(
		/datum/job_department/mall,
	)

	tgui_icon = FA_ICON_MONEY_BILL_1

	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_TZIMISCE)

	desensitized_base = DESENSITIZED_THRESHOLD
	description = "You are a investor who holds significant sway over the mall, and almost de facto controls it."

/datum/outfit/job/vampire/mall_investor
	name = JOB_MALL_INVESTOR
	jobtype = /datum/job/vampire/mall_investor
	uniform = /obj/item/clothing/under/vampire/voivode
	suit = /obj/item/clothing/suit/vampire/trench/voivode/purple
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	belt = /obj/item/storage/belt/sheath/vamp/sword
	l_pocket = /obj/item/smartphone/mall_investor
	r_pocket = /obj/item/vamp/keys/westfield/malleable
	backpack_contents = list(
		/obj/item/card/credit/elder =1,
		/obj/item/flashlight/seclite=1,
		/obj/item/knife/vamp = 1,
		/obj/item/reagent_containers/blood = 1,
	)
