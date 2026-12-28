/datum/discipline/obtenebration

/datum/discipline_power/obtenebration/shadowstep
	name = "Shadowstep"
	desc = "Turn the shadows into appendages to pull your enemies."

	level = 6
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_LYING | DISC_CHECK_IMMOBILE
	vitae_cost = 2
	toggled = TRUE

	violates_masquerade = TRUE

	var/datum/action/cooldown/spell/jaunt/ethereal_jaunt/shadow_jaunt

/datum/action/cooldown/spell/jaunt/ethereal_jaunt/shadowstep
	name = "Shadowstep"
	desc = "you cannot see that"

	button_icon_state = "jaunt"

	cooldown_time = 30 SECONDS
	spell_requirements = NONE

	jaunt_duration = 5 SECONDS
	jaunt_in_time = 0.5 SECONDS

/datum/discipline_power/obtenebration/shadowstep/activate()
	. = ..()
	var/turf/current_turf = get_turf(owner)
	if(current_turf.get_lumcount() <= 0.4)
		if(!shadow_jaunt || QDELETED(shadow_jaunt))
			shadow_jaunt = new(owner)
		shadow_jaunt.cast(owner)
	else
		owner.balloon_alert(owner, "The area is too bright for the shadow walking...")
		return FALSE

/datum/discipline_power/obtenebration/shadowstep/deactivate()
	if(shadow_jaunt && !QDELETED(shadow_jaunt))
		if(owner && istype(owner.loc, /obj/effect/dummy/phased_mob))
			qdel(owner.loc)
		if(owner && HAS_TRAIT_FROM(owner, TRAIT_IMMOBILIZED, REF(shadow_jaunt)))
			REMOVE_TRAIT(owner, TRAIT_IMMOBILIZED, REF(shadow_jaunt))
		QDEL_NULL(shadow_jaunt)
	return ..()

// /datum/discipline_power/obtenebration/shadowstep/deactivate()
// 	. = ..()
// 	return ..()

// /datum/discipline_power/obtenebration/shadowstep/New(datum/discipline/discipline)
// 	. = ..()
// 	if(owner.faction != sabbatites)
// 		return ..()
