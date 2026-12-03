SUBSYSTEM_DEF(home_plots)
	name = "Home Plots"
	ss_flags = SS_NO_FIRE
	dependencies = list(
		/datum/controller/subsystem/mapping,
		/datum/controller/subsystem/atoms,
		/datum/controller/subsystem/air,
	)
	/// plot_id = /datum/home_plot
	var/list/datum/home_plot/plots = list()
	/// area instance = /datum/home_plot
	var/list/datum/home_plot/plots_by_area = list()
	/// layout_id = layout_sig. Used at init to catch two different layouts sharing one layout_id.
	var/list/layout_sigs = list()
	var/list/accounts = list()
	/// id = /datum/home_decor_entry
	var/list/decor_catalog
	/// item_path = /datum/home_decor_entry
	var/list/decor_by_type

/datum/controller/subsystem/home_plots/Initialize()
	if(!CONFIG_GET(flag/home_plots_enabled))
		return SS_INIT_NO_NEED
	var/list/owners = load_owner_index()
	var/autoload = CONFIG_GET(flag/home_plots_autoload)
	for(var/area/vtm/interior/home_plot/plot_area in GLOB.areas)
		if(plot_area.type == /area/vtm/interior/home_plot)
			stack_trace("the base /area/vtm/interior/home_plot is placed on the map. Each plot needs its own subtype.")
			continue
		var/datum/home_plot/plot = new(plot_area)
		if(!plot.valid)
			qdel(plot)
			continue
		if(plots[plot.plot_id])
			stack_trace("duplicate home plot id '[plot.plot_id]'. Set a unique plot_id on the area.")
			qdel(plot)
			continue
		if(layout_sigs[plot.layout_id] && layout_sigs[plot.layout_id] != plot.layout_sig)
			stack_trace("home plot '[plot.plot_id]' shares layout_id '[plot.layout_id]' but its shape or fixtures differ from another plot using it.")
			qdel(plot)
			continue
		layout_sigs[plot.layout_id] = plot.layout_sig
		plots[plot.plot_id] = plot
		plots_by_area[plot_area] = plot
		// Snapshot before any saved home is loaded. This is what "abandon" restores.
		plot.snapshot_pristine()
		var/saved_owner = owners[plot.plot_id]
		if(istext(saved_owner) && length(saved_owner))
			plot.owner_ckey = saved_owner
			plot.last_meta = plot.read_meta(saved_owner)
			// No survey on file means there is nothing to unfold, so the plot is already as the owner left it.
			plot.home_loaded = !plot.last_meta
			if(autoload && plot.last_meta)
				plot.load_home()
	return SS_INIT_SUCCESS

/datum/controller/subsystem/home_plots/proc/plot_for_area(area/plot_area)
	return plots_by_area[plot_area]

/datum/controller/subsystem/home_plots/proc/plots_owned_by(ckey)
	var/owned = 0
	for(var/plot_id in plots)
		var/datum/home_plot/plot = plots[plot_id]
		if(plot.owner_ckey == ckey)
			owned++
	return owned

/datum/controller/subsystem/home_plots/proc/load_owner_index()
	if(!fexists(HOME_PLOT_OWNERS_FILE))
		return list()
	var/list/decoded = safe_json_decode(file2text(HOME_PLOT_OWNERS_FILE))
	return islist(decoded) ? decoded : list()

/datum/controller/subsystem/home_plots/proc/save_owner_index()
	var/list/index = list()
	for(var/plot_id in plots)
		var/datum/home_plot/plot = plots[plot_id]
		if(plot.owner_ckey)
			index[plot_id] = plot.owner_ckey
	home_plot_write_file(HOME_PLOT_OWNERS_FILE, json_encode(index))

/datum/controller/subsystem/home_plots/proc/home_plot_write_file(path, text)
	var/temp_path = "[path].tmp"
	fdel(temp_path)
	rustg_file_write(text, temp_path)
	fdel(path)
	fcopy(temp_path, path)
	fdel(temp_path)

/datum/controller/subsystem/home_plots/proc/home_collect_contents(atom/movable/root)
	var/list/found = list(root)
	var/index = 1
	while(index <= length(found))
		var/atom/movable/current = found[index++]
		for(var/atom/movable/child as anything in current.contents)
			found += child
	return found


/datum/controller/subsystem/home_plots/proc/init_decor_catalog()
	if(decor_catalog)
		return
	decor_catalog = list()
	decor_by_type = list()
	for(var/entry_type in subtypesof(/datum/home_decor_entry))
		var/datum/home_decor_entry/entry = new entry_type
		if(!entry.id || !ispath(entry.item_path, /obj))
			stack_trace("home decor entry [entry_type] needs an id and an item_path that is an /obj.")
			qdel(entry)
			continue
		if(decor_catalog[entry.id] || decor_by_type[entry.item_path])
			stack_trace("home decor entry [entry_type] duplicates an existing id or item_path.")
			qdel(entry)
			continue
		decor_catalog[entry.id] = entry
		decor_by_type[entry.item_path] = entry

/datum/controller/subsystem/home_plots/proc/get_decor(id)
	init_decor_catalog()
	return istext(id) ? decor_catalog[id] : null

/datum/controller/subsystem/home_plots/proc/account_path(ckey)
	return "[HOME_PLOT_SAVE_DIR]/[ckey(ckey)]/account.json"

/datum/controller/subsystem/home_plots/proc/get_account(ckey)
	ckey = ckey(ckey)
	if(accounts[ckey])
		return accounts[ckey]
	var/list/account = list("version" = HOME_ACCOUNT_VERSION, "vouchers" = 0, "owned" = list())
	var/path = account_path(ckey)
	var/is_new = !fexists(path)
	if(is_new)
		account["vouchers"] = CONFIG_GET(number/home_vouchers_starting)
	else
		var/list/decoded = safe_json_decode(file2text(path))
		if(islist(decoded))
			account["vouchers"] = max(0, round(text2num(decoded["vouchers"]) || 0))
			var/list/stored = decoded["owned"]
			if(islist(stored))
				// Unknown ids are kept, so retiring a catalog entry never deletes a player's purchase.
				for(var/id in stored)
					var/count = round(text2num(stored[id]) || 0)
					if(count > 0)
						account["owned"][id] = count
	accounts[ckey] = account
	if(is_new)
		save_account(ckey)
	return account

/datum/controller/subsystem/home_plots/proc/save_account(ckey)
	ckey = ckey(ckey)
	var/list/account = accounts[ckey]
	if(!account)
		return
	home_plot_write_file(account_path(ckey), json_encode(account))

/datum/controller/subsystem/home_plots/proc/vouchers_of(ckey)
	var/list/account = get_account(ckey)
	return account["vouchers"]

/// Positive or negative. Returns FALSE (and changes nothing) if it would go below zero.
/datum/controller/subsystem/home_plots/proc/adjust_vouchers(ckey, amount, reason)
	var/list/account = get_account(ckey)
	var/new_total = account["vouchers"] + round(amount)
	if(new_total < 0)
		return FALSE
	account["vouchers"] = new_total
	save_account(ckey)
	log_game("HOME PLOT: [ckey(ckey)] vouchers [amount >= 0 ? "+" : ""][amount] > [new_total] ([reason || "unspecified"]).")
	return TRUE

/datum/controller/subsystem/home_plots/proc/owned_count(ckey, id)
	var/list/account = get_account(ckey)
	return account["owned"][id] || 0

/datum/controller/subsystem/home_plots/proc/all_plots_loaded(ckey)
	for(var/plot_id in plots)
		var/datum/home_plot/plot = plots[plot_id]
		if(plot.owner_ckey == ckey && !plot.home_loaded)
			return FALSE
	return TRUE

/// Copies of this decor currently standing in plots held by ckey.
/datum/controller/subsystem/home_plots/proc/placed_count(ckey, datum/home_decor_entry/entry)
	var/placed = 0
	for(var/plot_id in plots)
		var/datum/home_plot/plot = plots[plot_id]
		if(plot.owner_ckey == ckey)
			placed += plot.placed_decor_count(entry.item_path)
	return placed

/// Whether the account may place this at all (free unlimited, bought unlimited, or owns a copy).
/datum/controller/subsystem/home_plots/proc/decor_unlocked(ckey, datum/home_decor_entry/entry)
	if(entry.unlimited && !entry.cost)
		return TRUE
	return owned_count(ckey, entry.id) > 0

/datum/controller/subsystem/home_plots/proc/decor_available(ckey, datum/home_decor_entry/entry)
	if(entry.unlimited)
		return decor_unlocked(ckey, entry) ? HOME_DECOR_UNLIMITED : 0
	return owned_count(ckey, entry.id) - placed_count(ckey, entry)

/datum/controller/subsystem/home_plots/proc/buy_decor(mob/user, id)
	var/datum/home_decor_entry/entry = get_decor(id)
	if(!entry || !user?.ckey)
		return FALSE
	if(entry.unlimited && decor_unlocked(user.ckey, entry))
		to_chat(user, span_warning("You already have that unlocked."))
		return FALSE
	var/list/account = get_account(user.ckey)
	if((account["owned"][entry.id] || 0) >= entry.max_owned)
		to_chat(user, span_warning("You already own as many of those as the registry allows."))
		return FALSE
	if(!adjust_vouchers(user.ckey, -entry.cost, "bought [entry.id]"))
		to_chat(user, span_warning("You cannot afford that."))
		return FALSE
	account["owned"][entry.id] = (account["owned"][entry.id] || 0) + 1
	save_account(user.ckey)
	to_chat(user, span_notice("Bought [entry.name]. It is waiting in your inventory."))
	return TRUE
