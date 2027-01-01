/datum/reagent/wyrmtaint
	name = "Sludge"
	description = "unidentified sludge"
	color = "#000000"
	taste_mult = 0
	chemical_flags = REAGENT_INVISIBLE
	metabolization_rate = 0.02 * REAGENTS_METABOLISM
	self_consuming = TRUE
	purge_multiplier = 0
	var/taint_cycles = 40

/datum/reagent/wyrmtaint/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, metabolization_ratio)
	. = ..()
	if(current_cycle >= taint_cycles )
		ADD_TRAIT(affected_mob, TRAIT_WYRMTAINTED, type)

/datum/reagent/wyrmtaint/on_mob_delete(mob/living/affected_mob)
	. = ..()
	REMOVE_TRAIT(affected_mob, TRAIT_WYRMTAINTED, type)

/datum/reagent/medicine/modafinil/magafinil
	name = "Magafinil"

/datum/reagent/medicine/modafinil/magafinil/on_mob_metabolize(mob/living/affected_mob)
	. = ..()
	affected_mob.st_add_stat_mod(STAT_ALERTNESS, 1, type)
	affected_mob.st_add_stat_mod(STAT_DEXTERITY, 1, type)
	affected_mob.st_add_stat_mod(STAT_PERCEPTION, 1, type)

/datum/reagent/medicine/modafinil/magafinil/on_mob_end_metabolize(mob/living/affected_mob)
	. = ..()
	affected_mob.st_remove_stat_mod(STAT_ALERTNESS, type)
	affected_mob.st_remove_stat_mod(STAT_DEXTERITY, type)
	affected_mob.st_remove_stat_mod(STAT_PERCEPTION, type)

/datum/reagent/medicine/modafinil/magafinil/on_mob_life(mob/living/carbon/metabolizer, seconds_per_tick, metabolization_ratio)
	. = ..()
	holder.add_reagent(/datum/reagent/wyrmtaint, 0.1 * metabolization_ratio * seconds_per_tick)

/datum/reagent/drug/happiness/magaloft
	name = "Magaloft"

/datum/reagent/drug/happiness/magaloft/on_mob_life(mob/living/carbon/metabolizer, seconds_per_tick, metabolization_ratio)
	. = ..()
	if(SPT_PROB(25, seconds_per_tick))
		holder.add_reagent(/datum/reagent/wyrmtaint, 0.1 * metabolization_ratio * seconds_per_tick)

/datum/reagent/medicine/neurine/magaversidin
	name = "Magaversidin"
	overdose_threshold = 15
	var/forgot = FALSE

/datum/reagent/medicine/neurine/magaversidin/overdose_process(mob/living/affected_mob, seconds_per_tick, metabolization_ratio)
	. = ..()
	if (!forgot)
		forgot = TRUE
		SEND_SIGNAL(affected_mob, COMSIG_ALL_MASQUERADE_REINFORCE)
		affected_mob.visible_message(span_danger("[affected_mob] looks around and is confused at where they are"))
		to_chat(affected_mob, span_warning("You can't seem to recall the last 20 minutes!"))
	if(prob(10))
		affected_mob.adjust_drowsiness(5 SECONDS)
	if(prob(35))
		affected_mob.adjust_dizzy_up_to(15 SECONDS, 100 SECONDS)

/datum/reagent/medicine/omnizine/anagath
	name = "Anagath F45.6"
	color = "#d02a2a"
	overdose_threshold = 100
	healing = 0.05

/datum/reagent/medicine/omnizine/anagath/on_mob_life(mob/living/carbon/affected_mob, seconds_per_tick, metabolization_ratio)
	. = ..()
	if(!get_shifter_splat(affected_mob))
		return
	if(holder)
		holder.del_reagent(type)
	affected_mob.vomit(VOMIT_CATEGORY_BLOOD, lost_nutrition = rand(20, 30))

/datum/reagent/medicine/omnizine/anagath/on_mob_metabolize(mob/living/affected_mob)
	. = ..()
	affected_mob.st_add_stat_mod(STAT_TEMPORARY_WILLPOWER, -2, type)

/datum/reagent/medicine/omnizine/anagath/on_mob_end_metabolize(mob/living/affected_mob)
	. = ..()
	affected_mob.st_remove_stat_mod(STAT_TEMPORARY_WILLPOWER, type)

/datum/reagent/drug/mushroomhallucinogen/maganosis
	name = "Maganosis"
	metabolization_rate = 0.5
	overdose_threshold = 40
	var/trance = FALSE

/datum/reagent/drug/mushroomhallucinogen/maganosis/on_mob_life(mob/living/carbon/psychonaut, seconds_per_tick, metabolization_ratio)
	. = ..()
	if (current_cycle >= 25)
		if (!trance)
			trance = TRUE
			psychonaut.apply_status_effect(/datum/status_effect/trance, 30 SECONDS, TRUE)

/datum/reagent/silver
	overdose_threshold = 100
	var/kiasyd = FALSE

/datum/reagent/silver/overdose_process(mob/living/affected_mob, seconds_per_tick, metabolization_ratio)
	. = ..()
	if (!kiasyd)
		kiasyd = TRUE
		if(get_shifter_splat(affected_mob))
			fera_silver_damage(affected_mob, 5)
			holder.del_reagent(type)
			affected_mob.vomit(VOMIT_CATEGORY_BLOOD, lost_nutrition = rand(20, 30))
			return
		var/mob/living/carbon/human/owner = affected_mob
		owner.set_body_sprite("kiasyd")
		owner.update_body_parts()
		owner.update_body()
