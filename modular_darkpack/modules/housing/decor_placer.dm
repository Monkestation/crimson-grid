/obj/item/home_decor_placer
	name = "decor placer"
	desc = "Registry-issued. Click a free spot in your residence to set down the selected piece, or switch it to put pieces away."
	icon = 'icons/obj/weapons/hand.dmi'
	icon_state = "greyscale"
	item_flags = NOBLUDGEON | DROPDEL
	var/datum/weakref/plot_ref
	var/decor_id
	/// "place" or "remove"
	var/mode = "place"

/obj/item/home_decor_placer/Initialize(mapload, datum/home_plot/plot)
	. = ..()
	if(plot)
		plot_ref = WEAKREF(plot)
	START_PROCESSING(SSobj, src)

/obj/item/home_decor_placer/Destroy()
	STOP_PROCESSING(SSobj, src)
	plot_ref = null
	return ..()

// It is a tool for one residence, so it dissolves the moment it leaves it.
/obj/item/home_decor_placer/process(seconds_per_tick)
	var/datum/home_plot/plot = plot_ref?.resolve()
	if(!plot || get_area(src) != plot.plot_area)
		qdel(src)

/obj/item/home_decor_placer/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	var/datum/home_plot/plot = plot_ref?.resolve()
	if(!plot || plot.owner_ckey != user.ckey)
		to_chat(user, span_warning("The placer does nothing for you here."))
		return ITEM_INTERACT_BLOCKING
	if(mode == "remove")
		if(plot.remove_decor(user, interacting_with))
			to_chat(user, span_notice("Put away."))
		return ITEM_INTERACT_SUCCESS
	if(!decor_id)
		to_chat(user, span_warning("Pick a piece from the console first."))
		return ITEM_INTERACT_BLOCKING
	plot.place_decor(user, get_turf(interacting_with), decor_id)
	return ITEM_INTERACT_SUCCESS
