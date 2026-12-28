/datum/discipline/obtenebration

/datum/discipline_power/obtenebration/shadowstep
	name = "Shadowstep"
	desc = "Turn the shadows into appendages to pull your enemies."

	level = 6
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_LYING | DISC_CHECK_IMMOBILE
	vitae_cost = 2
	toggled = TRUE

	violates_masquerade = TRUE

	cooldown_length = 20 SECONDS

	var/activating = FALSE
	var/datum/action/cooldown/spell/jaunt/ethereal_jaunt/ash/shadowstep/shadow_jaunt

/datum/action/cooldown/spell/jaunt/ethereal_jaunt/ash/shadowstep
	name = "Shadowstep"
	desc = "you cannot see that"

	button_icon_state = "jaunt"

	cooldown_time = 30 SECONDS
	spell_requirements = NONE

	jaunt_duration = 5 SECONDS
	jaunt_in_time = 0.5 SECONDS

	jaunt_type = /obj/effect/dummy/phased_mob/spell_jaunt/shadow_orb
	jaunt_in_type = /obj/effect/temp_visual/dir_setting/ash_shift/shadow_shift
	jaunt_out_type = /obj/effect/temp_visual/dir_setting/ash_shift/out/shadow_out

/obj/effect/dummy/phased_mob/spell_jaunt/shadow_orb
	/// Icon we draw our position indicator from
	phased_mob_icon = 'modular_vcg/modules/powers/icons/shadow_orb.dmi'
	/// Icon state we use for our position indicator
	phased_mob_icon_state = "shadow_orb"
	alpha = 180

/obj/effect/temp_visual/dir_setting/ash_shift/shadow_shift
	color = "#000000"
	alpha = 180

/obj/effect/temp_visual/dir_setting/ash_shift/out/shadow_out
	color = "#000000"
	alpha = 180

// /datum/discipline_power/obtenebration/black_metamorphosis/pre_activation_checks()
// 	. = ..()
// 	if(activating)
// 		owner.balloon_alert(owner, "You're already in the shadows...")
// 		return FALSE

// 	var/turf/current_turf = get_turf(owner)
// 	if(current_turf.get_lumcount() <= 0.2)
// 		activating = TRUE
// 		owner.balloon_alert(owner, "You're starting to melt into shadows...")
// 		return TRUE
// 	else
// 		owner.balloon_alert(owner, "The area is too bright for the shadow walking...")
// 		return FALSE

/datum/discipline_power/obtenebration/shadowstep/activate()
	. = ..()

	if(activating)
		owner.balloon_alert(owner, "You're already in the shadows...")
		return FALSE

	var/turf/current_turf = get_turf(owner)
	if(current_turf.get_lumcount() <= 0.4)
		activating = TRUE
		owner.balloon_alert(owner, "You're starting to melt into shadows...")
		if(!shadow_jaunt || QDELETED(shadow_jaunt))
			shadow_jaunt = new(owner)
		shadow_jaunt.cast(owner)
		return TRUE
	else
		owner.balloon_alert(owner, "The area is too bright for the shadow walking...")
		return FALSE
	return FALSE

	// activating = FALSE
	// var/turf/current_turf = get_turf(owner)
	// if(!shadow_jaunt || QDELETED(shadow_jaunt))
	// 	shadow_jaunt = new(owner)
	// shadow_jaunt.cast(owner)

/datum/discipline_power/obtenebration/shadowstep/deactivate()
	activating = FALSE
	if(shadow_jaunt && !QDELETED(shadow_jaunt))
		if(owner && istype(owner.loc, /obj/effect/dummy/phased_mob))

			var/obj/effect/dummy/phased_mob/spell_jaunt/shadow_orb/holder = owner.loc
			shadow_jaunt.end_jaunt(owner, holder, owner.loc)
		for(var/source in GET_TRAIT_SOURCES(owner, TRAIT_IMMOBILIZED))
			REMOVE_TRAIT(owner, TRAIT_IMMOBILIZED, source)
		QDEL_NULL(shadow_jaunt)
	return ..()

// /datum/discipline_power/obtenebration/shadowstep/deactivate()
// 	. = ..()
// 	return ..()

// /datum/discipline_power/obtenebration/shadowstep/New(datum/discipline/discipline)
// 	. = ..()
// 	if(owner.faction != sabbatites)
// 		return ..()
