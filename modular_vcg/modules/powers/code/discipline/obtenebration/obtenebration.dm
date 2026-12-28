/datum/discipline/obtenebration

/datum/discipline_power/obtenebration/shadowstep
	name = "Shadowstep"
	desc = "Turn the shadows into appendages to pull your enemies."

	level = 6
	check_flags = DISC_CHECK_CONSCIOUS | DISC_CHECK_CAPABLE | DISC_CHECK_LYING | DISC_CHECK_IMMOBILE
	vitae_cost = 2

	violates_masquerade = TRUE

	var/datum/action/cooldown/spell/jaunt/ethereal_jaunt/shadow_jaunt

/datum/action/cooldown/spell/jaunt/ethereal_jaunt/shadow_jaunt/exit_jaunt()
	. = ..()
	if(HAS_TRAIT(owner, TRAIT_IMMOBILIZED))
		REMOVE_TRAIT(owner, TRAIT_IMMOBILIZED, src)

/datum/discipline_power/obtenebration/shadowstep/activate()
	. = ..()
	shadow_jaunt = new(owner)
	shadow_jaunt.cast(owner)

	QDEL_IN(shadow_jaunt, 12 SECONDS)

// /datum/discipline_power/obtenebration/shadowstep/deactivate()
// 	. = ..()
// 	return ..()

// /datum/discipline_power/obtenebration/shadowstep/New(datum/discipline/discipline)
// 	. = ..()
// 	if(owner.faction != sabbatites)
// 		return ..()
