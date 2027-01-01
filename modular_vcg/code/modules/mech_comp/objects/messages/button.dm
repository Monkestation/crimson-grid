/obj/item/mcobject/messaging/button
	name = "button component"
	desc = "A button. Its red hue entices you to press it."
	item_flags = NO_PIXEL_RANDOM_DROP
	base_icon_state = "comp_button"
	icon_state = "comp_button"

/obj/item/mcobject/messaging/button/attack_hand(mob/user, list/modifiers)
	. = ..()
	if(.)
		return
	if(!anchored)
		return
	playsound(src, /datum/sound_effect/button_click, vol = 45, vary = FALSE, extrarange = SHORT_RANGE_SOUND_EXTRARANGE)
	flick("[base_icon_state]1", src)
	fire(stored_message)
	log_message("triggered by [key_name(user)]", LOG_MECHCOMP)
	return TRUE

/obj/item/mcobject/messaging/button/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	. = ..()
	if(isclosedturf(interacting_with))
		return
	user.transfer_item_to_turf(src, get_turf(interacting_with))
	update_appearance(UPDATE_ICON_STATE)
	return ITEM_INTERACT_SUCCESS

/obj/item/mcobject/messaging/button/update_icon_state()
	. = ..()
	var/turf/ground = get_turf(src)
	if(ground.is_blocked_turf(exclude_mobs = TRUE))
		base_icon_state = "comp_switch"
	else
		base_icon_state = "comp_button"
	icon_state = base_icon_state

/obj/item/mcobject/messaging/button/equipped(mob/user, slot, initial)
	. = ..()
	update_appearance(UPDATE_ICON_STATE)

/obj/item/mcobject/messaging/button/successful_animation()
	return
