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

/datum/outfit/job/vampire/mall_specialist
	name = JOB_MALL_SPECIALIST
	jobtype = /datum/job/vampire/mall_specialist
	uniform = /obj/item/clothing/under/vampire/office
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	id = /obj/item/card/mall
	l_pocket = /obj/item/smartphone/mall_specialist
	r_pocket = /obj/item/vamp/keys/westfield
	backpack_contents = list(
		/obj/item/card/credit=1,
	)

/obj/item/card/mall
	name = "mall lanyard"
	desc = "A generic retail lanyard."
	icon = 'modular_darkpack/modules/jobs/icons/id_items.dmi'
	icon_state = "green_id"
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/jobs/icons/id_onfloors.dmi')
	worn_icon = 'modular_darkpack/modules/jobs/icons/id_worn.dmi'

	shows_name = TRUE
	use_alt_title = TRUE
