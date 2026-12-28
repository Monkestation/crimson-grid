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
	if(owner.loc.get_lumcount() <= 0.4)
		shadow_jaunt = new(owner)
		shadow_jaunt.cast(owner)
	else
		to_chat(usr, span_warning("The area is too bright for the shadows to manifest!"))
		return FALSE

/datum/discipline_power/obtenebration/shadowstep/deactivate()
	if(shadow_jaunt && !QDELETED(shadow_jaunt))
		if(owner && istype(owner.loc, /obj/effect/dummy/phased_mob))
			var/obj/effect/dummy/phased_mob/holder = owner.loc
			qdel(holder)
		QDEL_NULL(shadow_jaunt)
	return ..()

// /datum/discipline_power/obtenebration/shadowstep/deactivate()
// 	. = ..()
// 	return ..()

// /datum/discipline_power/obtenebration/shadowstep/New(datum/discipline/discipline)
// 	. = ..()
// 	if(owner.faction != sabbatites)
// 		return ..()
