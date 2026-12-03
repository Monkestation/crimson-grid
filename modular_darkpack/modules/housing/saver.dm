/obj/effect/landmark/home_plot_fixture
	name = "home plot fixture"

/datum/map_template/home_plot_save
	name = "Home Plot Save"
	should_place_on_top = FALSE

/obj/machinery/home_plot_console
	name = "domicile console"
	desc = "Files, saves and reloads the residence you are standing in."
	icon = 'icons/obj/machines/wallmounts.dmi'
	icon_state = "airlock_control_standby"
	pixel_z = 32
	density = FALSE
	anchored = TRUE
	use_power = NO_POWER_USE
	interaction_flags_machine = INTERACT_MACHINE_ALLOW_SILICON | INTERACT_MACHINE_OFFLINE
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | ACID_PROOF | UNACIDABLE

/obj/machinery/home_plot_console/proc/bound_plot()
	return SShome_plots?.plot_for_area(get_area(src))

/obj/machinery/home_plot_console/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(.)
		return
	ui_interact(user)

/obj/machinery/home_plot_console/ui_interact(mob/user, datum/tgui/ui)
	. = ..()
	if(!CONFIG_GET(flag/home_plots_enabled))
		return
	ui = SStgui.try_update_ui(user, src, ui)
	if(!ui)
		ui = new(user, src, "HomePlot")
		ui.open()


/obj/machinery/home_plot_console/proc/add_decor_ui_data(list/data, mob/user, datum/home_plot/plot)
	SShome_plots.init_decor_catalog()
	data["vouchers"] = SShome_plots.vouchers_of(user.ckey)
	var/list/catalog = list()
	for(var/id in SShome_plots.decor_catalog)
		var/datum/home_decor_entry/entry = SShome_plots.decor_catalog[id]
		var/owned = SShome_plots.owned_count(user.ckey, id)
		var/placed = SShome_plots.placed_count(user.ckey, entry)
		var/obj/preview = entry.item_path
		catalog += list(list(
			"unlimited" = entry.unlimited,
			"unlocked" = SShome_plots.decor_unlocked(user.ckey, entry),
			// DmIcon wants the .dmi path as a string, plus the state to draw.
			"icon" = "[initial(preview.icon)]",
			"icon_state" = initial(preview.icon_state),
			"id" = entry.id,
			"name" = entry.name,
			"desc" = entry.desc,
			"category" = entry.category,
			"cost" = entry.cost,
			"max_owned" = entry.max_owned,
			"owned" = owned,
			"placed" = placed,
			"available" = max(0, owned - placed),
		))
	data["catalog"] = catalog
	var/obj/item/home_decor_placer/placer = locate() in user
	data["placer_id"] = placer?.decor_id
	data["placer_mode"] = placer?.mode

/obj/machinery/home_plot_console/proc/decor_act(action, list/params, mob/user, datum/home_plot/plot)
	if(plot.owner_ckey != user.ckey)
		return TRUE
	switch(action)
		if("buy")
			SShome_plots.buy_decor(user, params["id"])
		if("equip_placer")
			give_placer(user, plot, params["id"], params["mode"])
	return TRUE

/obj/machinery/home_plot_console/proc/give_placer(mob/user, datum/home_plot/plot, id, mode)
	if(!plot.home_loaded)
		to_chat(user, span_warning("Unfold your residence before decorating it."))
		return
	mode = (mode == "remove") ? "remove" : "place"
	var/datum/home_decor_entry/entry = SShome_plots.get_decor(id)
	if(mode == "place" && (!entry || SShome_plots.decor_available(user.ckey, entry) <= 0))
		return
	var/obj/item/home_decor_placer/placer = locate() in user
	if(!placer)
		placer = new(get_turf(user), plot)
		if(!user.put_in_hands(placer))
			qdel(placer)
			to_chat(user, span_warning("Your hands are full."))
			return
	placer.mode = mode
	if(mode == "place")
		placer.decor_id = entry.id
	balloon_alert(user, mode == "place" ? "The placer is set to [entry.name]." : "The placer is set to put pieces away.")

/obj/machinery/home_plot_console/ui_data(mob/user)
	var/list/data = list()
	data["enabled"] = SShome_plots?.initialized
	var/datum/home_plot/plot = bound_plot()
	data["bound"] = !!plot
	if(!plot)
		return data
	data["busy"] = plot.busy
	data["loaded"] = plot.home_loaded
	data["plot_name"] = plot.plot_area.name
	data["size"] = plot.depth > 1 ? "[plot.width]x[plot.height] over [plot.depth] levels" : "[plot.width]x[plot.height]"
	// Never hand a client anyone's ckey. All a non-owner learns is that it is taken.
	data["state"] = !plot.owner_ckey ? "free" : (plot.owner_ckey == user.ckey ? "mine" : "taken")
	data["owned"] = SShome_plots.plots_owned_by(user.ckey)
	data["max_owned"] = CONFIG_GET(number/home_plots_per_account)
	data["object_limit"] = HOME_MAX_OBJECTS
	if(plot.owner_ckey == user.ckey)
		data["has_save"] = !!plot.last_meta
		data["last_saved"] = plot.last_meta?["saved_at"]
		data["object_count"] = plot.last_meta?["objects"]
		data["cooldown"] = COOLDOWN_FINISHED(plot, save_cd) ? 0 : CEILING(COOLDOWN_TIMELEFT(plot, save_cd) / 10, 1)
		add_decor_ui_data(data, user, plot)
	return data

/obj/machinery/home_plot_console/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	. = ..()
	if(.)
		return
	var/datum/home_plot/plot = bound_plot()
	var/mob/user = ui.user
	if(!plot || plot.busy || !user.ckey || !CONFIG_GET(flag/home_plots_enabled))
		return TRUE
	switch(action)
		if("claim", "save", "load", "abandon")
			// Saving and loading yield, so they run off to the side and refresh the window when they finish.
			INVOKE_ASYNC(src, PROC_REF(run_plot_action), plot, user, action)
			return TRUE
		if("buy", "equip_placer")
			var/datum/home_plot/p = plot
			decor_act(action, params, user, p)
			SStgui.update_uis(src)
			return TRUE

/obj/machinery/home_plot_console/proc/run_plot_action(datum/home_plot/plot, mob/user, action)
	if(QDELETED(src) || QDELETED(plot) || QDELETED(user))
		return
	// Everything is re-checked here, because this runs after the click and the world has moved on.
	if(action == "claim")
		if(!plot.owner_ckey && plot.claim(user))
			to_chat(user, span_notice("The plot is yours. Save from this console before you leave."))
	else if(plot.owner_ckey == user.ckey)
		switch(action)
			if("save")
				if(plot.save_home(user))
					to_chat(user, span_notice("Residence filed."))
			if("load")
				// Serves both "unfold my residence" and "revert to the last save".
				if(plot.load_home())
					to_chat(user, span_notice("Residence unfolded from the last survey."))
				else
					to_chat(user, span_warning("The registry could not restore your residence."))
			if("abandon")
				if(plot.abandon(user))
					to_chat(user, span_notice("The plot has been returned to the registry."))

	SStgui.update_uis(src)
