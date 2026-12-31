/datum/job/vampire/primogen_ventrue
	title = JOB_PRIMOGEN_VENTRUE
	description = "Offer your infinite knowledge to Prince of the City. Maintain the local Jazz Club, in front of the Tower, and its Elysium."
	auto_deadmin_role_flags = DEADMIN_POSITION_HEAD
	faction = FACTION_CAMARILLA
	total_positions = 1
	spawn_positions = 1
	supervisors = SUPERVISOR_TRADITIONS
	req_admin_notify = 1
	minimal_player_age = 14
	exp_requirements = EXP_REQ_HEAD
	config_tag = "PRIMOGEN_VENTRUE"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/ventrue

	display_order = JOB_DISPLAY_ORDER_VENTRUE
	departments_list = list(
		/datum/job_department/camarilla,
	)

	tgui_icon = FA_ICON_CROWN

	minimal_generation = 12
	minimum_immortal_age = 50
	minimum_masquerade = 5
	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_VENTRUE)

	roundend_section = ROUNDEND_PRIMOGEN
	roundend_title = "Ventrue Primogen"
	roundend_survived = "survived, and the web of blood oaths binding " + CITY_NAME + " to the Blue Bloods held fast - one more board won in the Jyhad."
	roundend_died = "was killed in " + CITY_NAME + ", as the Blue Bloods quietly settle the matter of succession."

/datum/outfit/job/vampire/ventrue
	name = JOB_PRIMOGEN_VENTRUE
	jobtype = /datum/job/vampire/primogen_ventrue

	ears = /obj/item/radio/headset/darkpack
	id = /obj/item/card/primogen
	glasses = /obj/item/clothing/glasses/vampire/sun
	uniform = /obj/item/clothing/under/vampire/suit
	suit = /obj/item/clothing/suit/vampire/trench
	shoes = /obj/item/clothing/shoes/vampire
	l_pocket = /obj/item/smartphone/ventrue_primo
	backpack_contents = list(/obj/item/vamp/keys/ventrue/primogen=1, /obj/item/card/credit/elder=1, /obj/item/card/whip, /obj/item/card/steward, /obj/item/card/myrmidon)
