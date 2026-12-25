// only Tzi can examine and get info about flesh wall building
/obj/item/stack/sheet/meat/examine(mob/user)
	. = ..()
	var/mob/living/living_user = astype(user)
	if(living_user?.get_discipline(/datum/discipline/vicissitude))
		. += span_cult_italic("You can build a <b>[capitalize("flesh wall")]</b> by <b>right clicking</b> on an empty floor.")

// flesh wall building sounds
/datum/sound_effect/fleshwall_building
	file_paths = list(
		'sound/effects/changeling_absorb/changeling_absorb1.ogg',
		'sound/effects/changeling_absorb/changeling_absorb2.ogg',
		'sound/effects/changeling_absorb/changeling_absorb3.ogg',
		'sound/effects/changeling_absorb/changeling_absorb4.ogg',
		'sound/effects/changeling_absorb/changeling_absorb5.ogg',
		'sound/effects/changeling_absorb/changeling_absorb6.ogg',
	)

// You can build the fleshwall with right click, if you are Tzi
/obj/item/stack/sheet/meat/interact_with_atom_secondary(atom/interacting_with, mob/living/user, list/modifiers)
	if(!isopenturf(interacting_with))
		return NONE
	var/mob/living/living_user = astype(user)
	var/list/ignore_types_for_building_on = list()
	var/list/phrases_for_flesh_wall_building = list(
		"transforming flesh into wall...",
		"creating the flesh obstacle...",
		"connecting the bones and meat into wall...",
		"forming the flesh wall...",
		"weaving veins and tendons into...",
		"binding bloody veins into...",
		"bringing order into torn flesh...",
	)
	ignore_types_for_building_on += /obj/structure
	if(!living_user?.get_discipline(/datum/discipline/vicissitude))
		user.balloon_alert(user, "no clue, what to do with that!")
		return ITEM_INTERACT_BLOCKING
	var/turf/open/build_on = interacting_with
	if(!user.Adjacent(build_on))
		return ITEM_INTERACT_BLOCKING
	if(isgroundlessturf(build_on))
		user.balloon_alert(user, "can't place it here!")
		return ITEM_INTERACT_BLOCKING
	if(build_on.is_blocked_turf(exclude_mobs = TRUE, ignore_atoms = ignore_types_for_building_on))
		user.balloon_alert(user, "something is blocking the tile!")
		return ITEM_INTERACT_BLOCKING

	var/cost = 2 // Default flesh wall cost
	var/time = 4 SECONDS // build time
	if(get_amount() < cost)
		user.balloon_alert(user, "need [cost] meat!")
		return ITEM_INTERACT_BLOCKING
	user.balloon_alert(user, pick(phrases_for_flesh_wall_building))
	playsound(get_turf(user), /datum/sound_effect/fleshwall_building, 20, TRUE)
	if(!do_after(user, time, build_on))
		return ITEM_INTERACT_BLOCKING
	if(build_on.is_blocked_turf())
		user.balloon_alert(user, "something is blocking the tile!")
		return ITEM_INTERACT_BLOCKING
	if(!use(cost))
		user.balloon_alert(user, "not enough material!")
		return ITEM_INTERACT_BLOCKING
	new/obj/structure/fleshwall(build_on)
	user.balloon_alert(user, "flesh wall created")
	return ITEM_INTERACT_SUCCESS
