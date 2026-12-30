/obj/machinery/atm
	name = "\improper ATM machine"
	desc = "Check your balance or make a transaction."
	icon = 'modular_darkpack/modules/economy/icons/atm.dmi'
	icon_state = "atm"
	anchored = TRUE

	max_integrity = 250
	damage_deflection = 50 // CRIMSON EDIT CHANGE - ORIGINAL: damage_deflection = 20

	armor_type = /datum/armor/atm_armor	// CRIMSON EDIT ADDITION - ATM ARMOR

	light_color = COLOR_GREEN
	light_range = 2

	circuit = /obj/item/circuitboard/machine/atm

	var/logged_in = FALSE
	var/total_stored_cash = 0
	var/inserted_cash = 0
	// Just because there is account selected does not nesicarrly indicate logged_in is true. (you still have to enter your pin)
	var/datum/bank_account/logged_account

// CRIMSON EDIT ADDITION START - ATM ARMOR
/datum/armor/atm_armor
		melee = 50
		bullet = 80
		laser = 50
		energy = 50
		bomb = 25
		fire = 50
		acid = 50
		wound = 50
// CRIMSON EDIT ADDITION END

/obj/machinery/atm/Initialize(mapload)
	. = ..()
	if(mapload)
		total_stored_cash = rand(1000, 10000)

/obj/machinery/atm/on_deconstruction(disassembled)
	dump_cash()
	SEND_SIGNAL(SSdcs, COMSIG_GLOB_REPORT_CRIME, CRIME_ATM_TAMPERING, get_turf(src))
	if(prob(50))
		explosion(src, light_impact_range = 2, flash_range = 5, adminlog = TRUE)

/obj/machinery/atm/examine(mob/user)
	. = ..()
	if(logged_account)
		. += span_notice("The screen is active with an account logged in.")

	//CRIMSON GRID EDIT - PC
	if(locked)
		. += span_warning("It is locked out by the network.")
	//CRIMSON GRID EDIT END - PC

/obj/machinery/atm/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	//CRIMSON GRID EDIT - PC
	if(locked && (is_creditcard(tool) || iscash(tool)))
		to_chat(user, span_warning("[src] is locked out by the network."))
		return ITEM_INTERACT_BLOCKING
	//CRIMSON GRID EDIT END - PC
	if(is_creditcard(tool))
		var/obj/item/card/credit/card = tool
		if(logged_in)
			to_chat(user, span_notice("Someone is already logged in."))
			return ITEM_INTERACT_BLOCKING
		logged_account = card.registered_account
		to_chat(user, span_notice("Card swiped."))
		SEND_SIGNAL(src, COMSIG_ATM_CARD_SWIPED) //CRIMSON GRID EDIT - PC
		return ITEM_INTERACT_SUCCESS
	else if(iscash(tool))
		if(!logged_in)
			to_chat(user, span_notice("You need to be logged in."))
			return ITEM_INTERACT_BLOCKING
		var/value = tool.get_item_credit_value()
		inserted_cash += value
		to_chat(user, span_notice("You have deposited [value] [MONEY_NAME] into [src]. [src] now holds [inserted_cash] [MONEY_NAME]."))
		qdel(tool)
		return ITEM_INTERACT_SUCCESS

/obj/machinery/atm/ui_interact(mob/user, datum/tgui/ui)
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "Atm", name)
		ui.open()

/obj/machinery/atm/ui_data(mob/user)
	var/list/data = list()
	data["logged_in"] = logged_in
	data["card"] = logged_account ? TRUE : FALSE
	data["inserted_cash"] = inserted_cash
	if(logged_account)
		data["account_balance"] = logged_account.account_balance
		data["account_holder"] = logged_account.account_holder
		data["account_id"] = logged_account.account_id
		data["bank_pin"] = logged_account.bank_pin
	else
		data["account_balance"] = null
		data["account_holder"] = null
		data["account_id"] = null
		data["bank_pin"] = null

	return data

/obj/machinery/atm/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	//CRIMSON GRID EDIT - PC
	if(locked)
		return FALSE
	//CRIMSON GRID EDIT END - PC
	if(!logged_account)
		to_chat(usr, span_notice("You need to swipe your card before interacting with [src]."))
		return FALSE
	switch(action)
		if("login")
			if(params["bank_pin"] == logged_account.bank_pin)
				logged_in = TRUE
				SEND_SIGNAL(src, COMSIG_ATM_LOGIN) //CRIMSON GRID EDIT - PC
				return TRUE
			else
				SEND_SIGNAL(src, COMSIG_ATM_LOGIN_FAILED) //CRIMSON GRID EDIT - PC
				return FALSE
		if("logout")
			logged_in = FALSE
			logged_account = null
			return TRUE
		if("withdraw")
			var/amount = round(text2num(params["withdraw_amount"]))
			dispense_cash(amount, usr)
			return TRUE
		if("change_pin")
			var/new_pin = params["new_pin"]
			logged_account.bank_pin = new_pin
			return TRUE
		if("deposit")
			if(inserted_cash > 0)
				var/deposited = inserted_cash //CRIMSON GRID EDIT - PC
				logged_account.adjust_money(inserted_cash, "ATM: Deposit")
				to_chat(usr, span_notice("You have deposited [inserted_cash] [MONEY_NAME] into your card. Your new balance is [logged_account.account_balance] [MONEY_NAME]."))
				total_stored_cash += inserted_cash
				inserted_cash = 0
				SEND_SIGNAL(src, COMSIG_ATM_DEPOSIT, deposited) //CRIMSON GRID EDIT - PC
				return TRUE
			else
				to_chat(usr, span_notice("[src] is empty. Nothing to deposit."))
				return TRUE

/obj/machinery/atm/proc/dispense_cash(amount, mob/user)
	if(logged_account.account_balance < amount)
		to_chat(usr, span_notice("Insufficient funds."))
		return
	var/amount_drawn = 0
	while(amount > 0)
		var/drop_amount = min(amount, 1000)
		if(drop_amount > total_stored_cash)
			to_chat(user, span_notice("[src] has maxed out its withdraw limit"))
			break
		var/obj/item/stack/dollar/cash = new(loc, drop_amount)
		to_chat(user, span_notice("You have withdrawn [drop_amount] [MONEY_NAME]."))
		try_put_in_hand(cash, user)
		amount -= drop_amount
		total_stored_cash -= drop_amount
		amount_drawn += drop_amount
	logged_account.adjust_money(-amount_drawn, "ATM: Withdraw")
	//CRIMSON GRID EDIT - PC
	if(amount_drawn)
		SEND_SIGNAL(src, COMSIG_ATM_WITHDRAW, amount_drawn)
	//CRIMSON GRID EDIT END - PC

/obj/machinery/atm/proc/dump_cash()
	while(total_stored_cash > 0)
		var/drop_amount = min(total_stored_cash, 1000)
		new /obj/item/stack/dollar(loc, drop_amount)
		total_stored_cash -= drop_amount

/obj/item/circuitboard/machine/atm
	name = "\improper ATM Machine"
	greyscale_colors = CIRCUIT_COLOR_GENERIC
	build_path = /obj/machinery/atm
	req_components = list(
		/obj/item/stack/sheet/glass = 1,
		/datum/stock_part/servo = 2,
	)

