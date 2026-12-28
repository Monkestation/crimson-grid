/datum/job/vampire/capo
	title = JOB_CAPO
	faction = FACTION_GIOVANNI
	total_positions = 1
	spawn_positions = 1
	supervisors = "the Family and the Traditions"
	config_tag = "CAPO"
	outfit = /datum/outfit/job/vampire/capo
	job_flags = CITY_JOB_FLAGS
	display_order = 1
	departments_list = list(
		/datum/job_department/giovanni,
	)

	tgui_icon = FA_ICON_MONEY_CHECK_DOLLAR

	exp_required_type_department = EXP_TYPE_GIOVANNI
	exp_requirements = EXP_REQ_HEAD

	description = "Pure blood runs through your veins and, with it, old power. Throughout your long life you have learnt to hold onto two things and never let go: money, and family."
	minimum_masquerade = 0
	allowed_splats = list(SPLAT_KINDRED)
	allowed_clans = list(VAMPIRE_CLAN_GIOVANNI)

	roundend_section = ROUNDEND_LEADERS
	roundend_survived = "survived as the Family of " + CITY_NAME + " continued to turn a profit on the backs of the sorrowful dead."
	roundend_died = "was killed, but a Necromancer's soul never stops serving the Family - as their spirit is quickly bound onto the other end of the Family's ledgers."

/datum/outfit/job/vampire/capo
	name = JOB_CAPO
	jobtype = /datum/job/vampire/capo

	glasses = /obj/item/clothing/glasses/vampire/sun
	uniform = /obj/item/clothing/under/vampire/suit
	suit = /obj/item/clothing/suit/vampire/trench
	shoes = /obj/item/clothing/shoes/vampire
	l_pocket = /obj/item/smartphone/giovanni_capo
	r_pocket = /obj/item/vamp/keys/capo
	backpack_contents = list(/obj/item/card/credit/giovanniboss=1, /obj/item/ritual_tome/necromancy=1, /obj/item/vamp/keys/graveyard = 1)

/datum/memory/key/bank_vault_code
	var/remembered_code

/datum/memory/key/bank_vault_code/New(
	datum/mind/memorizer_mind,
	atom/protagonist,
	atom/deuteragonist,
	atom/antagonist,
	remembered_code,
)
	src.remembered_code = remembered_code
	return ..()

/datum/memory/key/bank_vault_code/get_names()
	return list("The bank vault code is [remembered_code].")

/datum/memory/key/bank_vault_code/get_starts()
	return list(
		"[protagonist_name] blurts out [remembered_code], then looks nervous. Were they supposed to say that...?"
	)

/datum/job/vampire/capo/after_spawn(mob/living/spawned, client/player_client)
	. = ..()
	var/obj/structure/vaultdoor/pincode/bank/door = locate() in GLOB.vault_doors
	if(door)
		spawned.mind.add_memory(/datum/memory/key/bank_vault_code, remembered_code = door.pincode)
	var/datum/pc_network/network = find_pc_network_by_name(PC_NETWORK_BIANCHI_BANK)
	network?.generate_network_password()
	network?.send_password_to(spawned)
