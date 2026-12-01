/datum/job/vampire/sabbatpack
	total_positions = 3
	spawn_positions = 3

/datum/job/vampire/sabbatgarou
	title = JOB_SABBAT_GAROU
	faction = FACTION_SABBAT
	supervisors = "Caine"
	config_tag = "SABBAT_PACK"
	outfit = /datum/outfit/job/vampire/sabbatpack
	job_flags = CITY_JOB_FLAGS
	allowed_splats = list(SPLAT_GAROU)
	allowed_tribes = list(TRIBE_BLACK_SPIRAL_DANCERS)
	departments_list = list(
		/datum/job_department/sabbat,
	)

	tgui_icon = FA_ICON_CROSS

	display_order = JOB_DISPLAY_ORDER_SABBATGAROU

	description = "You are a garou-member of the Sabbat, sent to help spread the Wyrm. You are assisting your fellow Sabbat pack with the rebellion against the Elders and the Camarilla, against the Jyhad, against the Masquerade and the Traditions, and the recognition of Caine as the true Dark Father of all Kindred kind. NOTE: BY PLAYING THIS ROLE YOU AGREE TO AND HAVE READ THE SERVER'S RULES ON ESCALATION FOR ANTAGS. KEEP THINGS INTERESTING AND ENGAGING FOR BOTH SIDES. KILLING PLAYERS JUST BECAUSE YOU CAN MAY RESULT IN A ROLEBAN."

	known_contacts = list(
		JOB_SABBAT_DUCTUS,
		JOB_SABBAT_PRIEST,
		JOB_SABBAT_PACK
	)
