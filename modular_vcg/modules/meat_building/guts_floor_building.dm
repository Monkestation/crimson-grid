/obj/item/guts
	// you can build 4 guts floor from 1 guts
	var/guts_length = 4

/obj/item/guts/examine(mob/user)
	. = ..()
	if(src.guts_length < 4)
		if(src.guts_length < 2)
			. += span_notice("You can see just a small amout of guts...")
		else
			. += span_notice("You can see some guts... Not so much...")
	else
		. += span_notice("You can see here many guts...")
	var/mob/living/living_user = astype(user)
	if(living_user?.get_discipline(/datum/discipline/vicissitude))
		. += span_cult_italic("You can build a <b>[capitalize("guts floor")]</b> by <b>right clicking</b> on an empty floor.")

// flesh wall building sounds
/datum/sound_effect/gutsfloor_building
	file_paths = list(
		'sound/mobs/non-humanoids/alien/alien_organ_cut.ogg',
		'sound/effects/changeling_absorb/changeling_absorb2.ogg',
		'sound/effects/meatslap.ogg',
		'sound/effects/changeling_absorb/changeling_absorb4.ogg',
		'sound/effects/splat.ogg',
		'sound/effects/changeling_absorb/changeling_absorb6.ogg',
	)

/obj/item/guts/interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(!isopenturf(interacting_with))
		return NONE
	var/mob/living/living_user = astype(user)
	var/list/phrases_for_guts_floor_building = list(
		"splattering the guts all over the floor...",
		"sew the flesh tissues into the surface...",
		"lining the edges with intestines and tendons...",
	)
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
	user.balloon_alert(user, pick(phrases_for_guts_floor_building))
	playsound(get_turf(user), /datum/sound_effect/gutsfloor_building, 7, TRUE)
	if(!do_after(user, time, build_on))
		return ITEM_INTERACT_BLOCKING
	if(build_on.is_blocked_turf())
		user.balloon_alert(user, "something is blocking the tile!")
		return ITEM_INTERACT_BLOCKING
	new/obj/effect/decal/gut_floor(build_on)
	user.balloon_alert(user, "guts floor created")
	if(src.guts_length != 1)
		src.guts_length -= cost
	else
		qdel(src)
	return ITEM_INTERACT_SUCCESS
