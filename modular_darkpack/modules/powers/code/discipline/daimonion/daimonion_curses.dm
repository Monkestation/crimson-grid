/datum/movespeed_modifier/daimonion_curse
	multiplicative_slowdown = 0.4

/datum/status_effect/condemnation
	abstract_type = /datum/status_effect/condemnation
	id = null
	tick_interval = STATUS_EFFECT_NO_TICK
	duration = 15 MINUTES // CRIMSON GRID ADD: RE-BAAL-ANCE (credits to  sian and silencer for their help)
	alert_type = NONE // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: alert_type = /atom/movable/screen/alert/status_effect/condemnation
	var/name = "Condemnation"
	var/genrequired = 13
	var/bloodcost = 1

	// CRIMSON GRID ADD START: RE-BAAL-ANCE

/datum/status_effect/condemnation/lying_weakness
	id = "lying_weakness"
	name = "No Lying Tongue"
	alert_type = /atom/movable/screen/alert/status_effect/condemnation/lying_weakness // CRIMSON GRID ADD: RE-BAAL-ANCE
	genrequired = 13
	bloodcost = 3 // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: bloodcost = 1

/datum/status_effect/condemnation/lying_weakness/on_apply()
	. = ..()
	if(ishuman(owner))
		var/mob/living/carbon/human/human_owner = owner
		human_owner.gain_trauma(/datum/brain_trauma/mild/mind_echo, TRAUMA_RESILIENCE_ABSOLUTE)
	owner.st_add_stat_mod(STAT_MANIPULATION, -1, "lying_weakness") // CRIMSON GRID ADD: RE-BAAL-ANCE
	to_chat(owner, span_redtext(span_bold("You can not tell a lie!")))// CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: to_chat(owner, span_userdanger(span_bold("You feel like a great curse was placed on you!")))
	ADD_TRAIT(owner, TRAIT_CONDEMNED, "lying_weakness")

/datum/status_effect/condemnation/lying_weakness/on_remove() // CRIMSON GRID ADD: RE-BAAL-ANCE
	. = ..()
	if(ishuman(owner))
		var/mob/living/carbon/human/human_owner = owner
		human_owner.cure_trauma_type(/datum/brain_trauma/mild/mind_echo, TRAUMA_RESILIENCE_ABSOLUTE)
	owner.st_remove_stat_mod(STAT_MANIPULATION, "lying_weakness")
	to_chat(owner, span_greentext(span_bold("You feel able to lie again!")))
	REMOVE_TRAIT(owner, TRAIT_CONDEMNED, "lying_weakness")

/atom/movable/screen/alert/status_effect/condemnation/lying_weakness // CRIMSON GRID ADD: RE-BAAL-ANCE

	name = "Cursed tongue"
	desc = "You've been cursed by infernal magic - making you unable to lie."
	icon_state = "crucible"

/datum/status_effect/condemnation/physical_weakness
	id = "physical_weakness"
	name = "Weakened Body" // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: name = "Baby Strength"
	genrequired = 12
	bloodcost = 4 // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: bloodcost = 2

/datum/status_effect/condemnation/physical_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_STRENGTH, -1, "physical_weakness")
	owner.st_add_stat_mod(STAT_DEXTERITY, -1, "physical_weakness") // CRIMSON GRID ADD: RE-BAAL-ANCE
	ADD_TRAIT(owner, TRAIT_CONDEMNED, "physical_weakness")
	to_chat(owner, span_redtext(span_info("Your body feels weaker!"))) // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: to_chat(owner, span_userdanger(span_bold("You feel like a great curse was placed on you!")))

/datum/status_effect/condemnation/physical_weakness/on_remove() // CRIMSON GRID ADD: RE-BAAL-ANCE
	. = ..()
	owner.st_remove_stat_mod(STAT_STRENGTH, "physical_weakness")
	owner.st_remove_stat_mod(STAT_DEXTERITY, "physical_weakness")
	REMOVE_TRAIT(owner, TRAIT_CONDEMNED, "physical_weakness")
	to_chat(owner, span_greentext(span_bold("You feel your strength return!")))

/datum/status_effect/condemnation/mental_weakness
	id = "mental_weakness"
	name = "Reap Mentality"
	genrequired = 11
	bloodcost = 4 // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: bloodcost = 3

/datum/status_effect/condemnation/mental_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_CHARISMA, -1, "mental_weakness")
	owner.st_add_stat_mod(STAT_INTELLIGENCE, -1, "mental_weakness") // CRIMSON GRID ADD: RE-BAAL-ANCE
	owner.st_add_stat_mod(STAT_WITS, -1, "mental_weakness") // CRIMSON GRID ADD: RE-BAAL-ANCE
	owner.st_add_stat_mod(STAT_TEMPORARY_WILLPOWER, -2, "mental_weakness") // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: owner.st_add_stat_mod(STAT_TEMPORARY_WILLPOWER, -1, "mental_weakness")
	ADD_TRAIT(owner, TRAIT_CONDEMNED, "mental_weakness")
	to_chat(owner, span_redtext(span_info("You can not think clearly!"))) // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: to_chat(owner, span_userdanger(span_bold("You feel like a great curse was placed on you!")))

/datum/status_effect/condemnation/mental_weakness/on_remove() // CRIMSON GRID ADD: RE-BAAL-ANCE
	. = ..()
	owner.st_remove_stat_mod(STAT_CHARISMA, "mental_weakness")
	owner.st_remove_stat_mod(STAT_INTELLIGENCE, "mental_weakness")
	owner.st_remove_stat_mod(STAT_WITS, "mental_weakness")
	owner.st_remove_stat_mod(STAT_TEMPORARY_WILLPOWER, "mental_weakness")
	REMOVE_TRAIT(owner, TRAIT_CONDEMNED, "mental_weakness")
	to_chat(owner, span_greentext(span_bold("Your head feels clear again!")))

// CRIMSON GRID ADD START: RE-BAAL-ANCE

/datum/status_effect/condemnation/gun_weakness
	id = "gun_weakness"
	name = "Firearm Inept"
	genrequired = 10
	bloodcost = 5

/datum/status_effect/condemnation/gun_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_FIREARMS, -2, "gun_weakness")
	RegisterSignal(owner, COMSIG_MOB_FIRED_GUN, PROC_REF(on_mob_fired_gun))
	ADD_TRAIT(owner, TRAIT_CONDEMNED, "gun_weakness")
	to_chat(owner, span_redtext(span_info("Your aim feels off!")))

/datum/status_effect/condemnation/gun_weakness/proc/on_mob_fired_gun(mob/user, obj/item/gun/gun_fired, target, params, zone_override, list/bonus_spread_values)
	SIGNAL_HANDLER
	bonus_spread_values[MIN_BONUS_SPREAD_INDEX] += 10
	bonus_spread_values[MAX_BONUS_SPREAD_INDEX] += 15


/datum/status_effect/condemnation/gun_weakness/on_remove()
	. = ..()
	owner.st_remove_stat_mod(STAT_FIREARMS, "gun_weakness")
	UnregisterSignal(owner, COMSIG_MOB_FIRED_GUN)
	REMOVE_TRAIT(owner, TRAIT_CONDEMNED, "gun_weakness")
	to_chat(owner, span_greentext(span_bold("You can shoot properly again!")))

/datum/status_effect/condemnation/melee_weakness
	id = "melee_weakness"
	name = "Melee Inept"
	genrequired = 10
	bloodcost = 5

/datum/status_effect/condemnation/melee_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_MELEE, -2, "melee_weakness")
	owner.st_add_stat_mod(STAT_BRAWL, -2, "melee_weakness")
	ADD_TRAIT(owner, TRAIT_CONDEMNED, "melee_weakness")
	to_chat(owner, span_redtext(span_info("Your combat skills feel hindered!")))

/datum/status_effect/condemnation/melee_weakness/on_remove()
	. = ..()
	owner.st_remove_stat_mod(STAT_MELEE, "melee_weakness")
	owner.st_remove_stat_mod(STAT_BRAWL, "melee_weakness")
	REMOVE_TRAIT(owner, TRAIT_CONDEMNED, "melee_weakness")
	to_chat(owner, span_greentext(span_bold("You can fight properly again!")))

// CRIMSON GRID ADD END: RE-BAAL-ANCE

/datum/status_effect/condemnation/damage_weakness // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: /datum/status_effect/condemnation/success_weakness
	id = "damage_weakness" // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: id = "success_weakness"
	name = "The Mark Of Doom"
	alert_type = /atom/movable/screen/alert/status_effect/condemnation/damage_weakness // CRIMSON GRID ADD: RE-BAAL-ANCE
	duration = 10 MINUTES // CRIMSON GRID ADD: RE-BAAL-ANCE
	genrequired = 10
	bloodcost = 6 // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: bloodcost = 5

/datum/status_effect/condemnation/damage_weakness/on_apply() // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGINAL: /datum/status_effect/condemnation/success_weakness/on_apply()
	. = ..()
	owner.add_movespeed_modifier(/datum/movespeed_modifier/daimonion_curse)
	owner.st_add_stat_mod(STAT_STAMINA, -2, "damage_weakness") // CRIMSON GRID ADD: RE-BAAL-ANCE
	ADD_TRAIT(owner, TRAIT_CONDEMNED, "damage_weakness")
	to_chat(owner, span_redtext(span_bold("You feel doomed to die!"))) // CRIMSON GRID EDIT: RE-BAAL-ANCE - ORIGNAL: to_chat(owner, span_userdanger(span_bold("You feel like a great curse was placed on you!")))

/datum/status_effect/condemnation/damage_weakness/on_remove() // CRIMSON GRID ADD: RE-BAAL-ANCE
	. = ..()
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/daimonion_curse)
	owner.st_remove_stat_mod(STAT_STAMINA, "damage_weakness")
	REMOVE_TRAIT(owner, TRAIT_CONDEMNED, "damage_weakness")
	to_chat(owner, span_greentext(span_bold("You feel free from your infernal doom!")))

/atom/movable/screen/alert/status_effect/condemnation/damage_weakness // CRIMSON GRID ADD: RE-BAAL-ANCE

	name = "The mark of doom"
	desc = "You've been cursed by infernal magic - Combat would undoubtably cause your doom."
	icon_state = "crucible"
