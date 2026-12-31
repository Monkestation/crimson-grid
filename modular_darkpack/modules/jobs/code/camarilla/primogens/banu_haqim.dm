/datum/job/vampire/primogen_banu
	title = JOB_PRIMOGEN_BANU_HAQIM
	description = "Offer your infinite knowledge to Prince of the City, while overseeing the Banu Haqim in the city. Monitor their contracts and ensure they remain true to the ways of the Clan. You have an official cover with the Police Department as a local civilian consultant, ensure things run smoothly, on either end."
	auto_deadmin_role_flags = DEADMIN_POSITION_HEAD
	faction = FACTION_CAMARILLA
	total_positions = 1
	spawn_positions = 1
	supervisors = SUPERVISOR_TRADITIONS
	req_admin_notify = 1
	minimal_player_age = 14
	exp_requirements = EXP_REQ_HEAD
	config_tag = "PRIMOGEN_BANU_HAQIM"
	job_flags = CITY_JOB_FLAGS
	outfit = /datum/outfit/job/vampire/banuprim
	desensitized_base = DESENSITIZED_THRESHOLD // CRIMSON EDIT ADDITION - JOB MOOD
	display_order = JOB_DISPLAY_ORDER_BANU
	departments_list = list(
		/datum/job_department/camarilla,
	)

	tgui_icon = FA_ICON_CROWN

	minimal_generation = 12
	minimum_immortal_age = 50
	minimum_masquerade = 5
	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_BANU_HAQIM, VAMPIRE_CLAN_BANU_HAQIM_VIZIER)

	roundend_section = ROUNDEND_PRIMOGEN
	roundend_title = "Banu Haqim Primogen"
	roundend_survived = "survived, and the Children of Haqim kept their seat at the Prince's table."
	roundend_died = "was destroyed, and the Judges will demand an accounting for their blood."

/datum/outfit/job/vampire/banuprim
	name = JOB_PRIMOGEN_BANU_HAQIM
	jobtype = /datum/job/vampire/primogen_banu

	ears = /obj/item/radio/headset/darkpack
	id = /obj/item/card/primogen
	glasses = /obj/item/clothing/glasses/vampire/yellow
	uniform = /obj/item/clothing/under/vampire/turtleneck_navy
	suit = /obj/item/clothing/suit/vampire/jacket
	shoes = /obj/item/clothing/shoes/vampire/jackboots
	l_pocket = /obj/item/smartphone/banu_primo
	backpack_contents = list(/obj/item/vamp/keys/banuhaqim/primogen=1, /obj/item/card/credit/elder=1, /obj/item/card/whip, /obj/item/card/steward, /obj/item/card/myrmidon)
