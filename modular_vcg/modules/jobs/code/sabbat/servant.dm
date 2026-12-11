/datum/job/vampire/sabbatservant
	title = JOB_SABBAT_SERVANT
	faction = FACTION_SABBAT
	total_positions = 2
	spawn_positions = 2
	supervisors = "Caine"
	config_tag = "SABBAT_SERVANT"
	outfit = /datum/outfit/job/vampire/sabbatservant
	job_flags = CITY_JOB_FLAGS
	allowed_splats = list(SPLAT_GHOUL)
	departments_list = list(
		/datum/job_department/sabbat,
	)

	tgui_icon = FA_ICON_CROSS

	description = "You are a servant of the Sabbat. You are charged with serving the Sabbat by doing all the menial tasks deemed insignificant by the Sabbat. NOTE: BY PLAYING THIS ROLE YOU AGREE TO AND HAVE READ THE SERVER'S RULES ON ESCALATION FOR ANTAGS. KEEP THINGS INTERESTING AND ENGAGING FOR BOTH SIDES. KILLING PLAYERS JUST BECAUSE YOU CAN MAY RESULT IN A ROLEBAN."
	minimum_masquerade = 0
	display_order = JOB_DISPLAY_ORDER_SABBATSERVANT
	whitelisted = TRUE

	known_contacts = list(
		JOB_SABBAT_DUCTUS,
		JOB_SABBAT_PRIEST,
		JOB_SABBAT_PACK
	)

/datum/outfit/job/vampire/sabbatservant
	name = JOB_SABBAT_SERVANT
	jobtype = /datum/job/vampire/sabbatpack
	l_pocket = /obj/item/smartphone/sabbat_servant
	r_pocket = /obj/item/vamp/keys/sabbat
	uniform = /obj/item/clothing/under/vampire/homeless
	backpack_contents = list(/obj/item/card/credit=1, /obj/item/rag=1)

/datum/outfit/job/vampire/sabbatpack/pre_equip(mob/living/carbon/human/H)
	. = ..()
	if(H.mind)
		H.mind.add_antag_datum(/datum/antagonist/sabbatist)

