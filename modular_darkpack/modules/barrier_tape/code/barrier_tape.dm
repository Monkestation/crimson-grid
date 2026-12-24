/obj/item/barrier_tape_creator
	name = "barrier tape roll"
	icon = 'modular_darkpack/modules/barrier_tape/icons/barriertape.dmi'
	icon_state = "tape_roll"
	abstract_type = /obj/item/barrier_tape_creator
	w_class = WEIGHT_CLASS_SMALL
	throwforce = 0
	throw_speed = 3
	throw_range = 7
	item_flags = NOBLUDGEON
	sound_vary = TRUE
	pickup_sound = /datum/sound_effect/generic_device_pickup
	drop_sound = /datum/sound_effect/generic_device_drop
	custom_price = 15

	var/tape_type = /obj/structure/barrier_tape
	var/datum/beam/tether
	var/place_windup = 1 SECONDS
	var/max_place_distance = 10 // if you can't see the other end of the tape, delete it

/obj/item/barrier_tape_creator/Destroy(force)
	. = ..()
	QDEL_NULL(tether)

/obj/item/barrier_tape_creator/update_overlays()
	. = ..()
	if(!QDELETED(tether))
		. += mutable_appearance(icon, "start", appearance_flags = RESET_COLOR|KEEP_APART)

/obj/item/barrier_tape_creator/interact_with_atom(atom/interacting_with, mob/living/user, list/modifiers)
	if(ismob(interacting_with.loc))
		return
	if(isitem(interacting_with))
		var/obj/item/item_target = interacting_with
		if(item_target.item_flags & IN_STORAGE)
			return

	var/turf/target_turf = get_turf(interacting_with)
	if(isclosedturf(target_turf))
		toggle_tape_trail(get_turf(user), user)
		return ITEM_INTERACT_SUCCESS

	if(tether)
		toggle_tape_trail(target_turf, user)
	else
		create_barricade(interacting_with, user)
	return ITEM_INTERACT_SUCCESS

/obj/item/barrier_tape_creator/attack_self(mob/user, modifiers)
	. = ..()
	toggle_tape_trail(get_turf(src), user)

/obj/item/barrier_tape_creator/proc/create_barricade(atom/atom_to_barricade, mob/user)
	if(!do_after(user, place_windup, src))
		return

	var/turf/target_turf = get_turf(atom_to_barricade)
	if(locate(tape_type) in target_turf)
		return
	var/form_solid_barrier = target_turf.is_blocked_turf(TRUE)
	var/obj/structure/barrier_tape/placed_barrier = new tape_type(target_turf, form_solid_barrier)
	if(form_solid_barrier)
		placed_barrier.layer = max(placed_barrier.layer, atom_to_barricade.layer + 0.1)
		placed_barrier.openable = FALSE
	playsound(src, 'sound/machines/click.ogg', 20, TRUE)

/obj/item/barrier_tape_creator/proc/toggle_tape_trail(turf/selected_turf, mob/user)
	if(!do_after(user, place_windup, src))
		return

	if(!tether)
		tether = selected_turf.Beam(
			user,
			"tape_v_0",
			'modular_darkpack/modules/barrier_tape/icons/barriertape.dmi',
			maxdistance = max_place_distance,
			beam_type = /obj/effect/ebeam/reacting/barrier,
			beam_color = color,
			emissive = FALSE,
			layer = BELOW_MOB_LAYER,
		)
		RegisterSignal(tether, COMSIG_QDELETING, PROC_REF(upon_tether_deleted))
	else
		for(var/obj/effect/ebeam as anything in tether.elements)
			var/turf/beam_turf = get_turf(ebeam)
			if(locate(tape_type) in beam_turf)
				continue
			new tape_type(beam_turf)
		if(!selected_turf.is_blocked_turf(TRUE) && !(locate(tape_type) in selected_turf))
			new tape_type(selected_turf)
		UnregisterSignal(tether, COMSIG_QDELETING) // to get rid of snag message
		QDEL_NULL(tether)

	playsound(src, 'sound/machines/click.ogg', 20, TRUE)
	update_appearance(UPDATE_OVERLAYS)

/obj/item/barrier_tape_creator/equipped(mob/user, slot, initial)
	. = ..()
	if(!tether)
		return
	if(!(slot & ITEM_SLOT_HANDS))
		QDEL_NULL(tether)

/obj/item/barrier_tape_creator/dropped(mob/user, silent)
	. = ..()
	if(!tether)
		return
	QDEL_NULL(tether)

/obj/item/barrier_tape_creator/proc/upon_tether_deleted(datum/source)
	SIGNAL_HANDLER
	tether = null // ensures tether is nulled when deleted by an ebeam effect
	update_appearance(UPDATE_OVERLAYS)
	if(ismob(loc))
		balloon_alert(loc, "[src] snags on something and snaps!")

/obj/effect/ebeam/reacting/barrier
	name = "tape barrier"
	react_on_init = TRUE

/obj/effect/ebeam/reacting/barrier/beam_entered(atom/movable/entered)
	. = ..()
	var/turf/current_turf = get_turf(src)
	if(current_turf.is_blocked_turf(exclude_mobs = TRUE, source_atom = src))
		QDEL_IN(owner, 1) // we do it this way to prevent runtimes in beam code

/obj/structure/barrier_tape
	name = "barrier tape"
	icon = 'modular_darkpack/modules/barrier_tape/icons/barriertape.dmi'
	icon_state = "tape-0"
	base_icon_state = "tape"
	abstract_type = /obj/structure/barrier_tape
	anchored = TRUE
	density = TRUE
	max_integrity = 10
	pass_flags_self =  PASSTABLE | PASSGRILLE | LETPASSTHROW
	projectile_cover = TRUE
	projectile_pass_rate = 90
	smoothing_flags = SMOOTH_BITMASK_CARDINALS
	smoothing_groups = SMOOTH_GROUP_BARRIER_TAPE
	canSmoothWith = SMOOTH_GROUP_BARRIER_TAPE + SMOOTH_GROUP_CLOSED_TURFS + SMOOTH_GROUP_CITY_WALL

	/// Can it be temporarily opened with help intent?
	var/openable = TRUE
	var/stay_open_time = 2 SECONDS
	var/pre_open_layer
	var/open_offset = 2
	COOLDOWN_DECLARE(cooldown_open)
	var/open_cooldown_time = 1 SECONDS

/obj/structure/barrier_tape/Initialize(mapload, no_smooth)
	if(no_smooth)
		smoothing_flags = null
		smoothing_groups = null
		canSmoothWith = null
	. = ..()
	AddElement(/datum/element/contextual_screentip_bare_hands, lmb_text = "Lift", lmb_text_combat_mode = "Tear")

/obj/structure/barrier_tape/CanAllowThrough(atom/movable/mover, border_dir)
	. = ..()
	if(density && isliving(mover)) // You Shall Not Pass!
		var/mob/living/living_mover = mover
		if(living_mover.body_position == STANDING_UP && living_mover.mob_size != MOB_SIZE_SMALL && !(HAS_TRAIT(living_mover, TRAIT_VENTCRAWLER_ALWAYS) || HAS_TRAIT(living_mover, TRAIT_VENTCRAWLER_NUDE)))
			return FALSE //If you're not laying down, or a small creature, or a ventcrawler, then no pass.
		return TRUE

/obj/structure/barrier_tape/CanAStarPass(to_dir, datum/can_pass_info/pass_info)
	if(density && pass_info.is_living)
		if(pass_info.can_ventcrawl && pass_info.mob_size != MOB_SIZE_SMALL)
			return FALSE
		return TRUE
	return ..()

/obj/structure/barrier_tape/atom_deconstruct(disassembled)
	. = ..()
	playsound(src, 'sound/items/poster/poster_ripped.ogg', 50, 1)
	if(prob(10))
		var/obj/effect/decal/cleanable/plastic/trash = new(drop_location())
		transfer_fingerprints_to(trash)

/obj/structure/barrier_tape/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(user.combat_mode)
		atom_destruction(MELEE)
		return TRUE

	if(!openable)
		balloon_alert(user, "unable!")
		return
	if(!COOLDOWN_FINISHED(src, cooldown_open))
		balloon_alert(user, "wait!")
		return
	if(!density)
		balloon_alert(user, "open already!")
		return

	user.visible_message(span_notice("[user] lifts [src], allowing for passage through nearby tape."))
	for(var/obj/structure/barrier_tape/connected_tape in view(1, src))
		connected_tape.lift_tape()

/obj/structure/barrier_tape/attack_hand_secondary(mob/user, list/modifiers)
	. = ..()
	atom_destruction(MELEE)
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN

/obj/structure/barrier_tape/proc/lift_tape()
	if(!density)
		return
	density = FALSE
	pre_open_layer = layer
	pixel_z += open_offset
	layer = max(ABOVE_ALL_MOB_LAYER, layer)
	addtimer(CALLBACK(src, PROC_REF(drop_tape)), stay_open_time, TIMER_UNIQUE|TIMER_DELETE_ME)

/obj/structure/barrier_tape/proc/drop_tape()
	density = TRUE
	pixel_z -= open_offset
	layer = pre_open_layer
	COOLDOWN_START(src, cooldown_open, open_cooldown_time)
