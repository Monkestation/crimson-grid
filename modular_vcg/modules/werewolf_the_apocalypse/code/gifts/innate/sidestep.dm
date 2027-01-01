//Crimson Grid Addition - Adds Code For Sidestepping Power
GLOBAL_LIST_EMPTY(umbral_exits)

/obj/transfer_point_vamp/umbral/exit/Initialize(mapload)//Crimson Grid addition - GLobal List for sidestepping
	. = ..()
	GLOB.umbral_exits += src

/obj/transfer_point_vamp/umbral/exit/Destroy(force)//Crimson Grod addition - Global List for sidestepping
	GLOB.umbral_exits -= src
	return ..()

/datum/storyteller_roll/gift/sidestep
	bumper_text = "Sidestep"
	difficulty = 6
	roll_output_type = ROLL_FLAG_ROLLER
	//no aplicable Stat cuz Gnosis is not a stat in the game

/datum/action/cooldown/power/gift/sidestep //The usual
	name = "Sidestep"
	desc = "The Fera steps through a reflective surface into the Umbra."
	button_icon_state = "call_of_the_wyld"
	rage_cost = null
	cooldown_time = 60 SECONDS
	innate_ability = TRUE

	/// The time it takes to enter the Umbra.
	var/phase_out_time = 5 SECONDS
	/// Static typecache of types that are counted as reflective.
	var/static/list/special_reflective_surfaces = typecacheof(list(
		/obj/structure/window,
		/obj/structure/mirror,
		/obj/machinery/status_display,
		/obj/structure/fluff/tv,
		/turf/open/water,
		/obj/item/plaque
	))

/datum/action/cooldown/power/gift/sidestep/Activate(atom/target) //activates and checks for fail conditions
	. = enter_umbra(owner)
	if(.)
		StartCooldown()
	return .


/datum/action/cooldown/power/gift/sidestep/proc/is_in_umbra(mob/living/user)
	var/turf/user_turf = get_turf(user)
	return user_turf && SSmapping.level_trait(user_turf.z, ZTRAIT_BASETURF) == /turf/open/umbra

/datum/action/cooldown/power/gift/sidestep/IsAvailable(feedback)//checks for avalability of the Ability
	. = ..()
	if(!.)
		return FALSE

	if(is_in_umbra(owner))
		if(feedback)
			to_chat(owner, span_warning("Sidestep can only be used to enter the Umbra."))
		return FALSE

/datum/action/cooldown/power/gift/sidestep/proc/enter_umbra(mob/living/user)
	var/atom/nearby_reflection = is_reflection_nearby(user)
	if(!nearby_reflection)
		to_chat(user, span_warning("There are no reflective surfaces nearby to enter the Umbra!"))
		return FALSE

	var/obj/transfer_point_vamp/umbral/exit/nearby_exit = find_nearest_umbral_exit(user)
	if(!nearby_exit?.exit)
		to_chat(user, span_warning("There is no matching Umbra portal for this location!"))
		return FALSE

	var/turf/destination_turf = get_umbra_destination(user, nearby_exit)
	if(!destination_turf)
		to_chat(user, span_warning("The matching Umbra portal is blocked!"))
		return FALSE

	var/datum/splat/werewolf/casting_splat = get_werewolf_splat(user)
	if(!casting_splat)
		return FALSE

	var/roll_result = SSroll.storyteller_roll_datum(user, user, /datum/storyteller_roll/gift/sidestep, bonus = casting_splat.gnosis + 1, difficulty = 6)
	if(roll_result != ROLL_SUCCESS)
		to_chat(user, span_warning("You fail to step through [nearby_reflection]."))
		return FALSE
	nearby_reflection.visible_message(span_warning("[nearby_reflection] begins to shimmer and shake slightly!"))

	if(!do_after(user, phase_out_time, nearby_reflection))
		return FALSE

	SEND_SIGNAL(user, COMSIG_MASQUERADE_VIOLATION)

	playsound(user, 'sound/effects/magic/ethereal_enter.ogg', 50, TRUE, -1)
	user.visible_message(
		span_boldwarning("[user] phases out of reality, vanishing before your very eyes!"),
		span_notice("You step through [nearby_reflection] and enter the Umbra."),
	)

	user.forceMove(destination_turf)

	playsound(destination_turf, 'modular_darkpack/modules/deprecated/sounds/portal_enter.ogg', 75, FALSE)
	return TRUE

//Crimson Grid Addition - Finds the nearest Umbral Exit for the user
/datum/action/cooldown/power/gift/sidestep/proc/find_nearest_umbral_exit(mob/living/user)
	var/turf/user_turf = get_turf(user)
	if(!user_turf)
		return null

	var/obj/transfer_point_vamp/umbral/exit/nearest
	var/nearest_distance = 40

	for(var/obj/transfer_point_vamp/umbral/exit/candidate in GLOB.umbral_exits)
		if(!candidate.exit)
			continue

		var/turf/candidate_turf = get_turf(candidate)
		if(!candidate_turf)
			continue

		var/distance = abs(user_turf.x - candidate_turf.x) + abs(user_turf.y - candidate_turf.y) + abs(user_turf.z - candidate_turf.z)
		if(distance < nearest_distance)
			nearest = candidate
			nearest_distance = distance

	return nearest

/datum/action/cooldown/power/gift/sidestep/proc/get_umbra_destination(mob/living/user, obj/transfer_point_vamp/umbral/exit/nearby_exit)
	var/turf/exit_turf = get_turf(nearby_exit.exit)
	if(!exit_turf)
		return null

	var/moved_dir = get_dir(user, nearby_exit)
	var/turf/destination_turf = get_open_turf_in_dir(nearby_exit.exit, moved_dir)
	if(!destination_turf)
		destination_turf = exit_turf

	if(!destination_turf.is_blocked_turf(exclude_mobs = TRUE, source_atom = user))
		return destination_turf

	for(var/turf/candidate_turf in range(1, exit_turf))
		if(!candidate_turf.is_blocked_turf(exclude_mobs = TRUE, source_atom = user))
			return candidate_turf

	return null

//Goes through nearby atoms and determines if one is reflective
/datum/action/cooldown/power/gift/sidestep/proc/is_reflection_nearby(atom/caster)
	for(var/atom/thing as anything in view(1, caster))
		if(isitem(thing))
			var/obj/item/item_thing = thing
			if(item_thing.IsReflect())
				return thing

		if(ishuman(thing))
			var/mob/living/carbon/human/human_thing = thing
			if(human_thing.check_reflect())
				return thing

		if(isturf(thing))
			var/turf/turf_thing = thing
			if(turf_thing.turf_flags & NOJAUNT)
				continue
			if(turf_thing.flags_ricochet & RICOCHET_SHINY)
				return thing

		if(is_type_in_typecache(thing, special_reflective_surfaces))
			return thing
	return null
