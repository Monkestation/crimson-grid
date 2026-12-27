/datum/splat/werewolf/shifter
	abstract_type = /datum/splat/werewolf/shifter
	splat_traits = list(
		TRAIT_POSSIBLE_WYRM,
		TRAIT_FERA_FORMS,
		TRAIT_FERA_FUR,
		TRAIT_FERA_RENOWN,
		TRAIT_FRENETIC_AURA,
		TRAIT_SILVER_WEAKNESS,
		TRAIT_SIDESTEPPER,
		TRAIT_RITE_OF_TALISMAN_DEDICATION, // CRIMSON GRID ADDITION - Fera have the Rite active by default because it's honestly stranger if they don't, lore-wise.
	)
	// id = SPLAT_FERA
	incompatible_splats = list(
		/datum/splat/werewolf
	) // We dont support being multiple fera or gaining kinfolk as a fera
	uses_rage = TRUE
	uses_gnosis = TRUE

	splat_priority = SPLAT_PRIO_SHIFTER

	/datum/splat/werewolf/shifter/on_gain()
	. = ..()
	owner.set_species(/datum/species/human/shifter/homid)
	add_power(/datum/action/cooldown/power/gift/howling)
	if(HAS_TRAIT(owner, TRAIT_SIDESTEPPER))
		add_power(/datum/action/cooldown/power/gift/sidestep)
	COOLDOWN_START(src, passive_regrowth_cd, 8 MINUTES)

	RegisterSignal(owner, COMSIG_LIVING_DEATH, PROC_REF(revert_to_breed_form))

	/datum/splat/werewolf/shifter/corax
	name = "Corax"
	id = SPLAT_CORAX
	splat_traits = list(
		TRAIT_POSSIBLE_WYRM,
		TRAIT_FERA_FORMS,
		TRAIT_FERA_FUR,
		TRAIT_FERA_RENOWN,
		TRAIT_FERA_FLIGHT,
		TRAIT_FRENETIC_AURA,
		TRAIT_GOLD_WEAKNESS,
		TRAIT_TRUE_NIGHT_VISION, // CRIMSON GRID ADDITION - allow corax to see in the dark, so they can snoop on people better
		TRAIT_SIDESTEPPER,
		TRAIT_RITE_OF_TALISMAN_DEDICATION, // CRIMSON GRID ADDITION - Fera have the Rite active by default because it's honestly stranger if they don't, lore-wise.
	)
	transformation_list = list(
		/datum/species/human/shifter/homid,
		/datum/species/human/shifter/war,
		/datum/species/human/shifter/feral
	)
	transformation_stats = list(
		SPECIES_FERA_WAR = list(
			STAT_STRENGTH = 1,
			STAT_STAMINA = 1,
			STAT_DEXTERITY = 1,
			STAT_MANIPULATION = -2,
			STAT_PERCEPTION = 3,
		),
		SPECIES_FERA_FERAL = list(
			STAT_STRENGTH = -1,
			STAT_DEXTERITY = 1,
			STAT_MANIPULATION = -3,
			STAT_PERCEPTION = 4,
		)
	)
	transformation_stat_clamps = list(
		SPECIES_FERA_WAR = list(
			STAT_APPEARANCE = 0
		),
	)
	transform_sound = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/corax_transform.ogg'
	mob_icons = list(
		SPECIES_FERA_WAR = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/corax_forms/crinos.dmi',
		SPECIES_FERA_FERAL = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/corax_forms/corvid.dmi'
	)
	transform_hud_icon = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/hud_transforms_corax.dmi'
	mimmicing_animal = /mob/living/basic/corvid/raven

	warcry_emote = "caw"

/datum/splat/werewolf/shifter/corax/on_gain()
	. = ..()
	add_power(/datum/action/cooldown/power/gift/eye_drink)
	owner.update_sight() // CRIMSON GRID ADDITION - allow corax to see in the dark, so they can snoop on people better

/datum/splat/werewolf/shifter/corax/on_lose_or_destroy()
	. = ..()
	remove_power(/datum/action/cooldown/power/gift/eye_drink)
	// CRIMSON GRID ADDITION START - allow corax to see in the dark, so they can snoop on people better
	if(!QDELETED(owner))
		owner.update_sight()
	// CRIMSON GRID ADDITION END

/mob/living/carbon/human/splat/kinfolk
	auto_splats = list(/datum/splat/werewolf/kinfolk)

/mob/living/carbon/human/splat/garou
	auto_splats = list(/datum/splat/werewolf/shifter/garou)

/mob/living/carbon/human/splat/corax
	auto_splats = list(/datum/splat/werewolf/shifter/corax)

//CRMISON GRID ADDITION START - adds scaling rage speed and slowdown immunites based on rage amount

/datum/splat/werewolf/proc/update_rage_effects()
	if(!owner)
		return
	var/is_fighting_form = istype(owner.dna?.species, /datum/species/human/shifter/war) || istype(owner.dna?.species, /datum/species/human/shifter/dire)
	var/rage_slowdown = -0.01 * clamp(rage, 0, permanent_rage)
	if(rage >= 3 && is_fighting_form)
		owner.add_or_update_variable_movespeed_modifier(/datum/movespeed_modifier/shifter/rage,multiplicative_slowdown = rage_slowdown)
	else
		owner.remove_movespeed_modifier(/datum/movespeed_modifier/shifter/rage)
	if(rage >= 6 && is_fighting_form)
		owner.add_movespeed_mod_immunities(type, /datum/movespeed_modifier/damage_slowdown)
	else
		owner.remove_movespeed_mod_immunities(type, /datum/movespeed_modifier/damage_slowdown)

/datum/movespeed_modifier/shifter/rage
	variable = TRUE

/datum/splat/werewolf/shifter/proc/clear_rage_effects()
	if(!owner)
		return
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/shifter/rage)
	owner.remove_movespeed_mod_immunities(type, /datum/movespeed_modifier/damage_slowdown)

//CRMISON GRID ADDITION END
