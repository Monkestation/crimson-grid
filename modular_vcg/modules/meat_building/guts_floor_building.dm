/obj/item/guts
	var/guts_length = 4

/obj/item/guts/interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(!isopenturf(interacting_with))
		return NONE
	var/mob/living/living_user = astype(user)
	if(!living_user?.get_discipline(/datum/discipline/vicissitude))
		user.balloon_alert(user, "no clue, what to do with that!")
		return ITEM_INTERACT_BLOCKING
	var/turf/open/build_on = interacting_with
	if(!user.Adjacent(build_on))
		return ITEM_INTERACT_BLOCKING
	if(isgroundlessturf(build_on))
		user.balloon_alert(user, "can't place it here!")
		return ITEM_INTERACT_BLOCKING
	if(build_on.is_blocked_turf())
		user.balloon_alert(user, "something is blocking the tile!")
		return ITEM_INTERACT_BLOCKING

	var/cost = 1 // 1 guts can make 4 guts floors
	var/time = 4 SECONDS // build time
	if(!do_after(user, time, build_on))
		return ITEM_INTERACT_BLOCKING
	if(build_on.is_blocked_turf())
		user.balloon_alert(user, "something is blocking the tile!")
		return ITEM_INTERACT_BLOCKING
	new/obj/effect/decal/gut_floor(build_on)
	user.balloon_alert(user, "guts floor created")
	if(src.guts_length != 0)
		src.guts_length -= cost
	else
		qdel(src)
	return ITEM_INTERACT_SUCCESS
