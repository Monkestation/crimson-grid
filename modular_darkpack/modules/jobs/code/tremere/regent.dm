/datum/job/vampire/regent
	title = JOB_CHANTRY_REGENT
	faction = FACTION_CAMARILLA
	total_positions = 1
	spawn_positions = 1
	supervisors = SUPERVISOR_CAMARILLA
	config_tag = "CHANTRY_REGENT"
	outfit = /datum/outfit/job/vampire/regent
	job_flags = CITY_JOB_FLAGS
	exp_required_type_department = EXP_TYPE_CHANTRY
	departments_list = list(
		/datum/job_department/chantry,
	)
	display_order = JOB_DISPLAY_ORDER_REGENT

	tgui_icon = FA_ICON_BOOK

	exp_requirements = EXP_REQ_HEAD

	description = "Lead the Chantry. You serve as both the Regent and Tremere Primogen. You report to the Tremere Lord of this region first, Prince second."
	minimum_masquerade = 4
	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_TREMERE)

	roundend_section = ROUNDEND_PRIMOGEN
	roundend_title = "Regent"
	roundend_survived = "survived, and advanced the interests of the Pyramid."
	roundend_died = "was killed in " + CITY_NAME + ", as their eager subordinates fill the void without much sorrow."

/datum/outfit/job/vampire/regent
	name = JOB_CHANTRY_REGENT
	jobtype = /datum/job/vampire/regent

	id = /obj/item/card/regent
	glasses = /obj/item/clothing/glasses/vampire/perception
	suit = /obj/item/clothing/suit/vampire/trench/archive
	shoes = /obj/item/clothing/shoes/vampire
	gloves = /obj/item/clothing/gloves/vampire/latex
	uniform = /obj/item/clothing/under/vampire/archivist
	r_pocket = /obj/item/vamp/keys/regent
	l_pocket = /obj/item/smartphone/tremere_regent
	accessory = /obj/item/clothing/accessory/pocketprotector/full
	belt = /obj/item/scythe/vamp
	backpack_contents = list(/obj/item/phone_book=1, /obj/item/ritual_tome/arcane=1, /obj/item/card/credit/elder=1)

