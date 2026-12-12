//Crimson Grid temporary taint system until DarkPack gets a real one.  Taint is 0 - 5 With 0 being untainted and 5 being the equivelent of the wyrm tainted garou sprite.

/datum/preference/numeric/wyrm_taint_mod
	category = PREFERENCE_CATEGORY_NON_CONTEXTUAL
	savefile_identifier = PREFERENCE_CHARACTER
	savefile_key = "wyrm_taint_mod"
	minimum = 0
	maximum = 5

/mob/living
	var/wyrm_taint_mod = 0 //Random simple mobs don't have taint

/mob/living/carbon/human/npc
	var/wyrm_taint_chance = 0.2 //What is the chance this NPC is tainted in percentage?
	var/wyrm_taint_min = 1 //If tainted what is the minimum level?
	var/wyrm_taint_max = 2 //If tainted what is the maximum level?

/mob/living/carbon/human/npc/bouncer/elysium
	wyrm_taint_chance = 0.7
	wyrm_taint_min = 1
	wyrm_taint_max = 3

/mob/living/carbon/human/npc/bouncer/endron
	wyrm_taint_chance = 1
	wyrm_taint_min = 3
	wyrm_taint_max = 5

/mob/living/carbon/human/npc/bouncer/giovanni
	wyrm_taint_chance = 0.7
	wyrm_taint_min = 1
	wyrm_taint_max = 3

/mob/living/carbon/human/npc/gummaguts
	wyrm_taint_chance = 1
	wyrm_taint_min = 1
	wyrm_taint_max = 3

/mob/living/carbon/human/npc/illegal
	wyrm_taint_chance = 0.4

/mob/living/carbon/human/npc/incel
	wyrm_taint_chance = 1
	wyrm_taint_min = 1
	wyrm_taint_max = 3

/mob/living/carbon/human/npc/Initialize(mapload)
	. = ..()
	if(prob(wyrm_taint_chance * 100))
		wyrm_taint_mod = rand(wyrm_taint_min, wyrm_taint_max)

/datum/preference/numeric/wyrm_taint_mod/create_default_value()
	return 0

/datum/preference/numeric/wyrm_taint_mod/apply_to_human(mob/living/carbon/human/target, taint, datum/preferences/preferences)
	target.wyrm_taint_mod = taint
