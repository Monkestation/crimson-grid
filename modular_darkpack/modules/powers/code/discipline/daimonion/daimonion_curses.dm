/datum/movespeed_modifier/daimonion_curse
	multiplicative_slowdown = 0.4

/datum/status_effect/condemnation
	abstract_type = /datum/status_effect/condemnation
	id = null
	tick_interval = STATUS_EFFECT_NO_TICK
	duration = 15 MINUTES // CRIMSON GRID ADD: RE-BAAL-ANCE (credits to  sian and silencer for their help)
	alert_type = NONE // CRIMSON GRID EDIT: RE-BAAL-ANCE
	var/name = "Condemnation"
	var/genrequired = 13
	var/bloodcost = 1

	// CRIMSON GRID ADD START: RE-BAAL-ANCE

/datum/status_effect/condemnation/lying_weakness
	id = "lying_weakness"
	name = "No Lying Tongue"
	duration = 20 MINUTES
	alert_type = /atom/movable/screen/alert/status_effect/lying_weakness
	genrequired = 13
	bloodcost = 2

/datum/status_effect/condemnation/lying_weakness/on_apply()
	. = ..()
	if(ishuman(owner))
		var/mob/living/carbon/human/human_owner = owner
		human_owner.gain_trauma(/datum/brain_trauma/mild/mind_echo, TRAUMA_RESILIENCE_ABSOLUTE)
	owner.st_add_stat_mod(STAT_MANIPULATION, -2, "lying_weakness")
	to_chat(owner, span_redtext(span_bold("Your tongue refuses to utter a single lie!"))) // this also functions as a roleplay effect and you can lie by omission

/datum/status_effect/condemnation/lying_weakness/on_remove()
	. = ..()
	if(ishuman(owner))
		var/mob/living/carbon/human/human_owner = owner
		human_owner.cure_trauma_type(/datum/brain_trauma/mild/mind_echo, TRAUMA_RESILIENCE_ABSOLUTE)
	owner.st_add_stat_mod(STAT_MANIPULATION, 2)
	to_chat(owner, span_greentext(span_bold("You feel able to lie again!")))

/atom/movable/screen/alert/status_effect/lying_weakness

	name = "Cursed tongue"
	desc = "You've been cursed by infernal magic - making you unable to lie."
	icon_state = "crucible"

/datum/status_effect/condemnation/physical_weakness
	id = "physical_weakness"
	name = "weakened body"
	genrequired = 12
	bloodcost = 3

/datum/status_effect/condemnation/physical_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_STRENGTH, -2, "physical_weakness")
	owner.st_add_stat_mod(STAT_DEXTERITY, -2, "physical_weakness")
	owner.st_add_stat_mod(STAT_STAMINA, -2, "physical_weakness")
	to_chat(owner, span_redtext(span_info("Your body feels weaker!")))

/datum/status_effect/condemnation/physical_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_STRENGTH, 2)
	owner.st_add_stat_mod(STAT_DEXTERITY, 2)
	owner.st_add_stat_mod(STAT_STAMINA, 2)
	to_chat(owner, span_greentext(span_bold("You feel your strength return!")))

/datum/status_effect/condemnation/mental_weakness
	id = "mental_weakness"
	name = "Reap Mentality"
	genrequired = 11
	bloodcost = 3

/datum/status_effect/condemnation/mental_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_CHARISMA, -2, "mental_weakness")
	owner.st_add_stat_mod(STAT_INTELLIGENCE, -2, "mental_weakness")
	owner.st_add_stat_mod(STAT_WITS, -2, "mental_weakness")
	owner.st_add_stat_mod(STAT_TEMPORARY_WILLPOWER, -2, "mental_weakness")
	to_chat(owner, span_redtext(span_info("Your head feels foggy and you struggle to focus!")))

/datum/status_effect/condemnation/mental_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_CHARISMA, 2)
	owner.st_add_stat_mod(STAT_INTELLIGENCE, 2)
	owner.st_add_stat_mod(STAT_WITS, 2)
	owner.st_add_stat_mod(STAT_TEMPORARY_WILLPOWER, 2)
	to_chat(owner, span_greentext(span_bold("Your head feels clear!")))

/datum/status_effect/condemnation/gun_weakness
	id = "gun_weakness"
	name = "Unskilled hands"
	genrequired = 10
	bloodcost = 4

/datum/status_effect/condemnation/gun_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_FIREARMS, -2, "gun_weakness")
	ADD_TRAIT(owner, TRAIT_CLUMSY,  "gun_weakness")
	to_chat(owner, span_redtext(span_info("Your hands feel clumsy!")))

/datum/status_effect/condemnation/gun_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_FIREARMS, 2)
	REMOVE_TRAIT(owner, TRAIT_CLUMSY, "gun_weakness")
	to_chat(owner, span_greentext(span_bold("You feel coordinated again!")))

/datum/status_effect/condemnation/melee_weakness
	id = "melee_weakness"
	name = "melee inept"
	genrequired = 10
	bloodcost = 4

/datum/status_effect/condemnation/melee_weakness/on_apply()
	. = ..()
	owner.st_add_stat_mod(STAT_MELEE, -2, "melee_weakness")
	owner.st_add_stat_mod(STAT_BRAWL, -2, "melee_weakness")
	to_chat(owner, span_redtext(span_info("Your memories of combat are faint!")))

/datum/status_effect/condemnation/melee_weakness/on_remove()
	. = ..()
	owner.st_add_stat_mod(STAT_MELEE, 2)
	owner.st_add_stat_mod(STAT_BRAWL, 2)
	to_chat(owner, span_greentext(span_bold("You remember how to fight properly!")))



/datum/status_effect/condemnation/success_weakness
	id = "success_weakness"
	name = "The Mark Of Doom."
	alert_type = /atom/movable/screen/alert/status_effect/success_weakness
	duration = 7 MINUTES
	genrequired = 10
	bloodcost = 5

/datum/status_effect/condemnation/success_weakness/on_apply()
	. = ..()
	owner.add_movespeed_modifier(/datum/movespeed_modifier/daimonion_curse)
	MODIFY_PHYSIOLOGY(owner, BRUTE, 2)
	MODIFY_PHYSIOLOGY(owner, BURN, 2)
	MODIFY_PHYSIOLOGY(owner, AGGRAVATED, 2)
	to_chat(owner, span_redtext(span_bold("You feel doomed to die!")))

/datum/status_effect/condemnation/success_weakness/on_remove()
	. = ..()
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/daimonion_curse)
	MODIFY_PHYSIOLOGY(owner, BRUTE, 0.50)
	MODIFY_PHYSIOLOGY(owner, BURN, 0.50)
	MODIFY_PHYSIOLOGY(owner, AGGRAVATED, 0.50)
	to_chat(owner, span_greentext(span_bold("You feel free from your infernal doom!")))

/atom/movable/screen/alert/status_effect/success_weakness

	name = "Condemnation"
	desc = "You've been cursed by infernal magic - combat would undoubtably cause your doom."
	icon_state = "crucible"

	// CRIMSON GRID ADD END: RE-BAAL-ANCE
