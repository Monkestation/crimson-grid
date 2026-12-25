/datum/job/vampire/mall_owner
	title = JOB_MALL_OWNER
	faction = FACTION_CITY
	total_positions = 1
	spawn_positions = 1
	supervisors = "Yourself"
	config_tag = "JOB_MALL_OWNER"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/mall_owner

	display_order = JOB_DISPLAY_ORDER_MALL_OWNER
	departments_list = list(
		/datum/job_department/mall,
	)

	tgui_icon = FA_ICON_MONEY_BILL_1

	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_TZIMISCE)

	desensitized_base = DESENSITIZED_THRESHOLD
	minimal_generation = 10
	description = {"You fancy yourself the Voivode of your very own land, like the ancient Dragons of legend.
	Who is anyone to try to say otherwise?
	Pull the strings of your cover from behind the scenes,
	let your ghoul, the manager, handle public matters."}

/datum/outfit/job/vampire/mall_owner
	name = JOB_MALL_OWNER
	jobtype = /datum/job/vampire/mall_owner
	uniform = /obj/item/clothing/under/vampire/voivode
	suit = /obj/item/clothing/suit/vampire/trench/voivode/purple
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	belt = /obj/item/storage/belt/sheath/vamp/rapier
	id = /obj/item/card/mall
	l_pocket = /obj/item/smartphone/mall_owner
	r_pocket = /obj/item/vamp/keys/westfield/tzim
	backpack_contents = list(
		/obj/item/card/credit/elder =1,
		/obj/item/flashlight/seclite=1,
		/obj/item/knife/vamp = 1,
		/obj/item/reagent_containers/blood = 1,
	)
