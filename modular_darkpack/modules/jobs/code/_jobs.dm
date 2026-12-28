// Default vampire base type.
/datum/job
	/// The list of alternative job titles people can pick from, null by default.
	var/list/alt_titles = null // ALTERNATIVE_JOB_TITLES

	///List of splats that are allowed to do this job.
	var/list/allowed_splats
	///List of species that are limited to a certain amount of that species doing this job. e.g: list(SPLAT_NONE = -1, SPLAT_GHOUL = -1, SPLAT_KINDRED = -1)
	var/list/splat_slots

	// VTM
	///Minimum vampire Generation necessary to do this job.
	var/minimal_generation = HIGHEST_GENERATION_LIMIT
	//Maximum vampire generation to play the job.
	var/maximal_generation = LOWEST_GENERATION_LIMIT
	///Minimum Masquerade level necessary to do this job.
	var/minimum_masquerade = 0
	/// Character must be at least this age (in years) since embrace (chronological_age - age) to join as role.
	var/minimum_immortal_age = 0
	/// Character must not be over this age (in years) since embrace (chronological_age - age) to join as role. (Defaults null, set to desired age.)
	var/maximum_immortal_age = null
	///List of Clans that are allowed to do this job.
	var/list/allowed_clans
	///List of Clans that are disallowed to do this job.
	var/list/disallowed_clans

	// WTA
	///Minimum Renown Rank necessary to do this job.
	var/minimal_renown_rank
	///List of Tribes that are allowed to do this job.
	var/list/allowed_tribes
	var/list/disallowed_tribes
	///List of Auspices that are allowed to do this job.
	var/list/allowed_auspice
	var/list/disallowed_auspice


	///If this job requires whitelisting before it can be selected for characters.
	var/whitelisted = FALSE
	///Guestbook flags, to establish who knowns who etc
	var/guestbook_flags = NONE

	/// which roundend section this job shows up in, ROUNDEND_LEADERS or ROUNDEND_PRIMOGEN - doesnt show up if null
	var/roundend_section
	/// title shown at roundend, uses the job title if null
	var/roundend_title
	/// roundend line if they survived, goes after "The [title], [name],"
	var/roundend_survived = "survived the night."
	/// roundend line if they met final death, goes after "The [title], [name],"
	var/roundend_died = "met Final Death in " + CITY_NAME + "."

// Default vampire job outfits.
/datum/outfit/job/vampire
	uniform = /obj/item/clothing/under/vampire/sport
	id = null
	ears = null
	belt = null
	back = /obj/item/storage/backpack
	shoes = /obj/item/clothing/shoes/vampire
	box = null
	pda_slot = null
	var/uses_default_clan_clothes = FALSE
	var/list/wallet_contents = list()
	var/no_wallet = FALSE

/datum/outfit/job/vampire/pre_equip(mob/living/carbon/human/H, visuals_only)
	. = ..()
	if(uses_default_clan_clothes == TRUE && uniform == initial(uniform))
		var/datum/splat/vampire/kindred/kindred = get_kindred_splat(H)
		if(kindred)
			if(H.jumpsuit_style == PREF_SUIT)
				if(!shoes)
					shoes = /obj/item/clothing/shoes/vampire
				if(kindred.clan.male_clothes && !uniform)
					uniform = kindred.clan.male_clothes
			else
				if(!shoes)
					shoes = /obj/item/clothing/shoes/vampire/heels
				if(kindred.clan.female_clothes && !uniform)
					uniform = kindred.clan.female_clothes
		else
			if(H.jumpsuit_style == PREF_SKIRT)
				if(!shoes)
					shoes = /obj/item/clothing/shoes/vampire
				if(!uniform)
					uniform = /obj/item/clothing/under/vampire/red
			else
				if(!shoes)
					shoes = /obj/item/clothing/shoes/vampire/heels
				if(!uniform)
					uniform = /obj/item/clothing/under/vampire/sport
	if(visuals_only)
		return
	auto_assign_wallet()

// DARKPACK EDIT - Wallets and money splits, and identification.
/datum/outfit/job/vampire/proc/auto_assign_wallet()
	if(no_wallet)
		return
	// fuck editing all these jobs manually goddamn kiss my ass
	var/assigned_wallet = FALSE
	if(!id)
		id = /obj/item/storage/wallet/darkpack
		assigned_wallet = TRUE
	else if(ispath(id, /obj/item/storage/wallet))
		assigned_wallet = TRUE

	if(!assigned_wallet && !r_pocket)
		r_pocket = /obj/item/storage/wallet/darkpack
		assigned_wallet = TRUE

	if(!assigned_wallet && r_pocket && ispath(r_pocket, /obj/item/vamp/keys))
		wallet_contents += r_pocket
		r_pocket = /obj/item/storage/wallet/darkpack
		assigned_wallet = TRUE
	else if(ispath(r_pocket, /obj/item/storage/wallet))
		assigned_wallet = TRUE

	if(!assigned_wallet && !l_pocket)
		l_pocket = /obj/item/storage/wallet/darkpack
		assigned_wallet = TRUE

	if(!assigned_wallet && l_pocket && ispath(l_pocket, /obj/item/vamp/keys))
		wallet_contents += l_pocket
		l_pocket = /obj/item/storage/wallet/darkpack
		assigned_wallet = TRUE
	else if(ispath(l_pocket, /obj/item/storage/wallet))
		assigned_wallet = TRUE

	if(!assigned_wallet)
		CRASH("[src] doesn't have a spot for a wallet! Check their configuration, please.")
	for(var/path in backpack_contents)
		if(ispath(path, /obj/item/vamp/keys) || ispath(path, /obj/item/card))
			wallet_contents += path
			backpack_contents -= path
			continue

/datum/outfit/job/vampire/post_equip(mob/living/carbon/human/user, visuals_only = FALSE)
	. = ..()
	if(visuals_only)
		return

	var/list/all_items = user.gather_belongings()

	// DARKPACK EDIT START - Wallets and money splits, and identification.
	var/obj/item/storage/wallet/wallet = locate() in all_items
	if(wallet)
		for(var/path in wallet_contents)
			var/number = wallet_contents[path] || 1 // Default to 1
			for(var/i in 1 to number)
				all_items += new path(wallet)

	var/datum/bank_account/account = SSeconomy.bank_accounts_by_id["[user.account_id]"]
	var/obj/item/card/credit/credit_card = locate() in all_items
	if(account && account.account_id == user.account_id)
		if(!credit_card && wallet)
			credit_card = new(wallet) // make one
		credit_card?.set_account(account)
	else
		account = null

	var/total_money = credit_card ? rand(credit_card.min_starting_wealth, credit_card.max_starting_wealth) : 0
	switch(user.st_get_stat(STAT_FINANCE))
		if(0)
			if(!CONFIG_GET(flag/punishing_zero_dots))
				total_money += rand(50, 100)
				account?.paycheck_amount = 15
		if(1)
			total_money += rand(100, 200)
			account?.paycheck_amount = 40
		if(2)
			total_money += rand(300, 600)
			account?.paycheck_amount = 80
		if(3)
			total_money += rand(800, 1200)
			account?.paycheck_amount = 120
		if(4)
			total_money += rand(1200, 1600)
			account?.paycheck_amount = 160
		if(5)
			total_money += rand(2000, 3000)
			account?.paycheck_amount = 250

	if(wallet) // wallet is needed for loose cash
		var/obj/item/stack/dollar/cash_stack = new(wallet)
		var/cash_money = total_money
		if(account) // no bank account somehow? get full cash back
			switch(user.st_get_stat(STAT_STREETWISE))
				if(0)
					cash_money = total_money * 0.9
				if(1)
					cash_money = total_money * 0.8
				if(2)
					cash_money = total_money * 0.6
				if(3)
					cash_money = total_money * 0.4
				if(4)
					cash_money = total_money * 0.2
				if(5)
					cash_money = total_money * 0.1
		cash_money = min(floor(cash_money), cash_stack.max_amount - 1)
		if(cash_money > 0)
			cash_stack.add(cash_money)
		else
			qdel(cash_stack)
		total_money -= cash_money
	account?.adjust_money(total_money)

	var/country_of_origin = user.dna.country_of_origin
	if(country_of_origin && wallet)
		var/driving_skill = user.st_get_stat(STAT_DRIVE)
		if(country_of_origin == "United States")
			if(!driving_skill)
				new /obj/item/identification/drivers_license/state_issued_id(wallet)
			else
				new /obj/item/identification/drivers_license(wallet)
		else
			if(driving_skill)
				new /obj/item/identification/drivers_license/international(wallet)
			new /obj/item/identification/passport(wallet)

	if(wallet && user.client?.prefs.read_preference(/datum/preference/toggle/spawn_without_wallet))
		var/list/wallet_contents = list()
		for(var/item in wallet.contents)
			wallet_contents += item
		wallet.atom_storage.remove_all(update_storage = FALSE)
		qdel(wallet)
		for(var/obj/item/item as anything in wallet_contents)
			item.equip_to_best_slot(user)
	// DARKPACK EDIT END - Wallets and money splits, and identification.

/datum/job/after_spawn(mob/living/spawned, client/player_client)
	. = ..()
	if(!(guestbook_flags & GUESTBOOK_FORGETMENOT))
		for(var/mob/player_mob as anything in GLOB.player_list)
			if((player_mob == spawned) || !player_mob.mind?.assigned_role)
				continue
			var/datum/job/player_mob_job = player_mob.mind.assigned_role
			var/list/common_departments = player_mob_job.departments_list & departments_list //wonky
			//if we satisfy at least one condition, add us to their guestbook
			if(player_mob_job.guestbook_flags & GUESTBOOK_OMNISCIENT || \
				((player_mob_job.guestbook_flags & GUESTBOOK_JOB) && (player_mob_job.type == src.type)) || \
				((player_mob_job.guestbook_flags & GUESTBOOK_DEPARTMENT) && length(common_departments)))
				player_mob.mind.guestbook.add_guest(player_mob, spawned, spawned.mind.name, spawned.mind.name, silent = TRUE)
			//if we satisfy at least one condition, add them to our guestbook
			if(guestbook_flags & GUESTBOOK_OMNISCIENT || \
				((guestbook_flags & GUESTBOOK_JOB) && (src.type == player_mob_job.type)) || \
				((guestbook_flags & GUESTBOOK_DEPARTMENT) && length(common_departments)))
				spawned.mind.guestbook.add_guest(spawned, player_mob, player_mob.mind.name, player_mob.mind.name, silent = TRUE)
	var/obj/item/smartphone/phone = locate() in spawned.contents
	if(phone)
		phone.update_initialized_contacts(spawned, player_client)

/datum/job/vampire/get_lobby_icon()
	return icon(DEFAULT_HUDS_DMI, "hudno_id")

/datum/job/vampire
	abstract_type = /datum/job/vampire
	exp_required_type = EXP_TYPE_PLAYTIME
	exp_granted_type = EXP_TYPE_PLAYTIME
	tgui_icon = FA_ICON_QUESTION

/**
 * This type is used to indicate a lack of a job.
 * The mind variable assigned_role will point here by default.
 * As any other job datum, this is a singleton.
 **/

/datum/job/vampire/unassigned
	title = JOB_ORDINARY_CITIZEN
	rpg_title = "Peasant"


/// Returns information pertaining to this job's radio.
/datum/job/vampire/get_radio_information()
	return

/datum/job/vampire/after_spawn(mob/living/spawned, client/player_client)
	. = ..()
	spawned.add_faction(faction)
