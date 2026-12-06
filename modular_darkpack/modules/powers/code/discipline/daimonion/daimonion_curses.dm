/datum/movespeed_modifier/daimonion_curse
	multiplicative_slowdown = 0.4

/datum/status_effect/condemnation
	abstract_type = /datum/status_effect/condemnation
	id = null
	tick_interval = STATUS_EFFECT_NO_TICK
	duration = 5 MINUTES // CRIMSON GRID ADD: RE-BAAL-ANCE (credits to  sian and silencer for their help)
	alert_type = /atom/movable/screen/alert/status_effect/daimonion_condemnation
	var/name = "Condemnation"
	var/genrequired = 13
	var/bloodcost = 1

	// CRIMSON GRID ADD START: RE-BAAL-ANCE

/datum/status_effect/condemnation/lying_weakness
	id = "lying_weakness"
	name = "No Lying Tongue"
	duration = 7 MINUTES
	genrequired = 13
	bloodcost = 2

/datum/status_effect/condemnation/lying_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_MANIPULATION, -2, "lying_weakness")
	to_chat(owner, span_userdanger(span_bold("Your tongue refuses to utter a single lie!")))

/datum/status_effect/condemnation/lying_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_MANIPULATION, 2)
	to_chat(owner, span_userdanger(span_bold("You feel able to lie again!")))

/datum/status_effect/condemnation/physical_weakness
	id = "physical_weakness"
	name = "Baby Strength"
	genrequired = 12
	bloodcost = 4

/datum/status_effect/condemnation/physical_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_STRENGTH, -2, "physical_weakness")
	to_chat(owner, span_userdanger(span_bold("Your muscles feel atrophied and weak!")))

/datum/status_effect/condemnation/physical_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_STRENGTH, 2)
	to_chat(owner, span_userdanger(span_bold("You feel your strength return!")))

/datum/status_effect/condemnation/mental_weakness
	id = "mental_weakness"
	name = "Reap Mentality"
	genrequired = 11
	bloodcost = 4

/datum/status_effect/condemnation/mental_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_CHARISMA, -2, "mental_weakness")
	owner.st_add_stat_mod(STAT_INTELLIGENCE, -2, "mental_weakness")
	owner.st_add_stat_mod(STAT_WITS, -2, "mental_weakness")
	owner.st_add_stat_mod(STAT_TEMPORARY_WILLPOWER, -2, "mental_weakness")
	to_chat(owner, span_userdanger(span_bold("Your head feels foggy and you struggle to focus!")))

/datum/status_effect/condemnation/mental_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_CHARISMA, 2)
	owner.st_add_stat_mod(STAT_INTELLIGENCE, 2)
	owner.st_add_stat_mod(STAT_WITS, 2)
	owner.st_add_stat_mod(STAT_TEMPORARY_WILLPOWER, 2)
	to_chat(owner, span_userdanger(span_bold("Your head feels clear!")))

/datum/status_effect/condemnation/combat_weakness
	id = "combat_weakness"
	name = "Unskilled hands"
	duration = 2 MINUTES
	genrequired = 10
	bloodcost = 6

/datum/status_effect/condemnation/combat_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_MELEE, -2, "combat_weakness")
	owner.st_add_stat_mod(STAT_FIREARMS, -2, "combat_weakness")
	owner.st_add_stat_mod(STAT_BRAWL, -2, "combat_weakness")
	ADD_TRAIT(owner, TRAIT_CLUMSY,  "combat_weakness")
	to_chat(owner, span_userdanger(span_bold("Your hands feel clumsy!")))

/datum/status_effect/condemnation/combat_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_MELEE, 2)
	owner.st_add_stat_mod(STAT_FIREARMS, 2)
	owner.st_add_stat_mod(STAT_BRAWL, 2)
	REMOVE_TRAIT(owner, TRAIT_CLUMSY, "combat_weakness")
	to_chat(owner, span_userdanger(span_bold("You feel coordinated again!")))



/datum/status_effect/condemnation/success_weakness
	id = "success_weakness"
	name = "The Mark Of Doom"
	genrequired = 10
	bloodcost = 8

/datum/status_effect/condemnation/success_weakness/on_apply()
	. = ..()
	owner.add_movespeed_modifier(/datum/movespeed_modifier/daimonion_curse)
	owner.st_add_stat_mod(STAT_STAMINA, -2, "success_weakness")
	to_chat(owner, span_userdanger(span_bold("You feel doomed to die!")))

/datum/status_effect/condemnation/success_weakness/on_remove()
	. = ..()
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/daimonion_curse)
	owner.st_add_stat_mod(STAT_STAMINA, 2)
	to_chat(owner, span_userdanger(span_bold("You feel free from your infernal doom!")))

/atom/movable/screen/alert/status_effect/daimonion_condemnation
	name = "Condemnation"
	desc = "You've been cursed by infernal magic - temporarily weakening your body and spirit."
	icon_state = "crucible"

	// CRIMSON GRID ADD END: RE-BAAL-ANCE
