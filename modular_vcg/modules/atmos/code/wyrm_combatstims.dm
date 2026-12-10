/// gas causes wyrm corruption alongside a stimulant/healing effect basically a slightly neautured version of nitrilium. The powergamer gas is free from confindment
/datum/gas/wyrm_combatstims
	id = "wyrm_combatstims"
	name = "combat stims"
	desc = "An experimental gas that has been found to be a quite potent stimulant with almost no side effects your doctor assured you."
	gas_overlay = "nitrium" // Reuses the existing nitrium gas overlay.
	moles_visible = MOLES_GAS_VISIBLE
	primary_color = COLOR_DARK_RED

/datum/reagent/wyrm_combatstims
	name = "Magadon Brand Combat Stimulants"//we love stimulants
	description = "A volatile gas that induces shouting and stimulant effects"
	metabolization_rate = 0.5 * REAGENTS_METABOLISM
	color = COLOR_DARK_RED
	taste_description = "sulfur"
	chemical_flags = REAGENT_NO_RANDOM_RECIPE
	metabolized_traits = list(TRAIT_WYRMTAINTED)

/datum/reagent/wyrm_combatstims/on_mob_metabolize(mob/living/affected_mob)
	. = ..()
	affected_mob.add_movespeed_modifier(/datum/movespeed_modifier/reagent/wyrm_combatstims)
	RegisterSignal(affected_mob, COMSIG_MOB_SAY, PROC_REF(force_yell))


/datum/reagent/wyrm_combatstims/proc/force_yell(datum/source, list/speech_args)//MORE YELLING
	SIGNAL_HANDLER

	var/message = speech_args[SPEECH_MESSAGE]
	if(!length(message) || message[1] == "*")
		return

	speech_args[SPEECH_MESSAGE] = "[message]!!"//I LIKE YELLING
	return COMPONENT_UPPERCASE_SPEECH

/datum/reagent/wyrm_combatstims/on_mob_life(mob/living/affected_mob, seconds_per_tick, metabolization_ratio)
	. = ..()
	var/brute_heal = affected_mob.adjust_brute_loss(
		-0.5 * metabolization_ratio * seconds_per_tick,
		updating_health = FALSE,
		required_bodytype = BODYTYPE_ORGANIC,
	)
	if(brute_heal)
		return UPDATE_MOB_HEALTH

/datum/reagent/wyrm_combatstims/on_mob_end_metabolize(mob/living/affected_mob, metabolization_ratio)
	. = ..()
	affected_mob.remove_movespeed_modifier(/datum/movespeed_modifier/reagent/wyrm_combatstims)
	UnregisterSignal(affected_mob, COMSIG_MOB_SAY, PROC_REF(force_yell))


/// Register the gas with the lungs after the base lung reactions are set up.
/obj/item/organ/lungs/Initialize(mapload)
	. = ..()
	add_gas_reaction(/datum/gas/wyrm_combatstims, while_present = PROC_REF(consume_wyrm_combatstims))

/obj/item/organ/lungs/proc/consume_wyrm_combatstims(mob/living/carbon/breather, datum/gas_mixture/breath, wyrm_scream_pp, old_wyrm_scream_pp)
	breathe_gas_volume(breath, /datum/gas/wyrm_combatstims)
	if(!breather.reagents)
		return

	// Keep a small, steady dose while breathing the gas; it then clears through normal reagent metabolism.
	var/current_dose = breather.reagents.get_reagent_amount(/datum/reagent/wyrm_combatstims)
	var/dose_to_add = max(0, 2 - current_dose)
	if(dose_to_add)
		breather.reagents.add_reagent(/datum/reagent/wyrm_combatstims, dose_to_add)

/datum/movespeed_modifier/reagent/wyrm_combatstims
	multiplicative_slowdown = -0.45


/// gas can with wyrm stims in gas is technically aquireable outside of can but uh how?
/obj/item/tank/internals/emergency_oxygen/wyrm_combatstims
	name = "magabreathe canister"
	desc = "The newest in medical technology we get the medecine directly into your lungs. Whats in it? Who knows. Has a faint reddish tint in the gas gauge. Use irresposarably!"
	volume= 20
	distribute_pressure = TANK_CLOWN_RELEASE_PRESSURE + 2
	brand = "magadon"

/obj/item/tank/internals/emergency_oxygen/wyrm_combatstims/populate_gas()
	var/total_moles = (20 * ONE_ATMOSPHERE*1.3) * volume / (R_IDEAL_GAS_EQUATION * T20C)
	air_contents.set_gas(/datum/gas/oxygen, total_moles * 0.95)
	air_contents.set_gas(/datum/gas/wyrm_combatstims, total_moles * 0.05)

/obj/item/clothing/mask/gas/darkpack/tactical//Burger Lady Mask I need aura
	name = "tactical gas mask"
	flags_inv = HIDEFACIALHAIR | HIDEFACE | HIDEEYES | HIDEEARS | HIDESNOUT
	flags_cover = MASKCOVERSMOUTH | MASKCOVERSEYES | PEPPERPROOF
	visor_flags_cover = MASKCOVERSMOUTH | MASKCOVERSEYES | PEPPERPROOF
	brand = "magadon"
	desc = "A mask befitting a burger loving individual, Provides protection from smoke, smog."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "gasmask_tactical"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

