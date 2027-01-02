/**
 * # Needs Home Soil
 *
 * Causes a vampire to need to keep soil
 * from their homeland on their person, or
 * else they start losing power (blood)
 * periodically.
 *
 */
/datum/component/needs_home_soil
	var/obj/item/ground_heir/soil

/datum/component/needs_home_soil/Initialize(obj/item/ground_heir/soil)
	. = ..()

	if (!istype(soil, /obj/item/ground_heir))
		return COMPONENT_INCOMPATIBLE
	src.soil = soil

	RegisterSignal(soil, COMSIG_QDELETING, PROC_REF(handle_soil_destroyed))

/datum/component/needs_home_soil/Destroy(force)
	. = ..()
	STOP_PROCESSING(SSdcs, src)
	soil = null

/datum/component/needs_home_soil/RegisterWithParent()
	if (!isliving(parent))
		return COMPONENT_INCOMPATIBLE

	RegisterSignal(soil, COMSIG_MOVABLE_MOVED, PROC_REF(handle_soil_moved))

/datum/component/needs_home_soil/UnregisterFromParent()
	UnregisterSignal(soil, COMSIG_MOVABLE_MOVED)

/datum/component/needs_home_soil/proc/handle_soil_moved(obj/item/ground_heir/source, atom/OldLoc, dir)
	SIGNAL_HANDLER

	var/mob/living/needs_soil = parent
	if (needs_soil.contains(source))
		STOP_PROCESSING(SSdcs, src)
	else
		START_PROCESSING(SSdcs, src)

/datum/component/needs_home_soil/process(seconds_per_tick)
	if (!SPT_PROB(3, seconds_per_tick))
		return

	var/mob/living/lacking_soil = parent
	lacking_soil.adjust_blood_pool(-1)

	to_chat(lacking_soil, span_warning("You are missing your home soil. Being without it weakens you..."))

/datum/component/needs_home_soil/proc/handle_soil_destroyed(obj/item/ground_heir/source, force)
	SIGNAL_HANDLER

	// Deal 25% of their health in clone damage and reduce their bloodpool size by 3, to a minimum of 8
	var/mob/living/lacking_soil = parent
	lacking_soil.apply_damage(0.25 * lacking_soil.getMaxHealth(), AGGRAVATED)
	lacking_soil.adjust_blood_pool(-3)

	to_chat(lacking_soil, span_danger("Your home soil has been destroyed! Its loss debilitates you."))

	qdel(src)
