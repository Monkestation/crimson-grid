/datum/splat/werewolf/shifter
	abstract_type = /datum/splat/werewolf/shifter
	splat_traits = list(
		TRAIT_POSSIBLE_WYRM,
		TRAIT_FERA_FORMS,
		TRAIT_FERA_FUR,
		TRAIT_FERA_RENOWN,
		TRAIT_FRENETIC_AURA,
		TRAIT_SILVER_WEAKNESS,
		TRAIT_SIDESTEPPER, //Crimson Grid Addition - Adds The Sidestep Power to the splat wich allows to enter the Penumbra
		TRAIT_RITE_OF_TALISMAN_DEDICATION, // CRIMSON GRID ADDITION - Fera have the Rite active by default because it's honestly stranger if they don't, lore-wise.
	)
	// id = SPLAT_FERA
	incompatible_splats = list(
		/datum/splat/werewolf
	) // We dont support being multiple fera or gaining kinfolk as a fera
	uses_rage = TRUE
	uses_gnosis = TRUE

	splat_priority = SPLAT_PRIO_SHIFTER

	var/list/transformation_list = list()
	/// Stats added and removed upon gaining the species of the splat. Assoc list indexed by the species ids for each form
	var/list/transformation_stats
	var/list/transformation_stat_clamps
	var/transform_sound = 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/transform.ogg'
	COOLDOWN_DECLARE(transform_cd)
	/**
	 * [SPECIES_ID -> dmi path] assoc list
	 *
	 * Only required for forms that you can into (corax lack dire and bestial)
	 * and acctually have custom sprite behavoir (homid are exempt, bestial are fluff added to homid)
	 */
	var/list/mob_icons = list(
		SPECIES_FERA_BESTIAL = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/garou_forms/glabro.dmi',
		SPECIES_FERA_WAR = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/garou_forms/crinos.dmi',
		SPECIES_FERA_DIRE = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/garou_forms/hispo.dmi',
		SPECIES_FERA_FERAL = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/garou_forms/lupus.dmi'
	)
	var/transform_hud_icon = 'modular_darkpack/modules/werewolf_the_apocalypse/icons/hud_transforms.dmi'
	/// Type path of the animal we look like in our feral form
	var/mob/living/basic/mimmicing_animal
	COOLDOWN_DECLARE(passive_healing_cd)
	COOLDOWN_DECLARE(passive_regrowth_cd)
	COOLDOWN_DECLARE(gnosis_regain_cd)

	/// Emote uses for activations of gifts and other things
	var/warcry_emote = "howl"
	/// Items stashed by Rite of Talisman Dedication while in a form that cannot equip items, as weakref(item) = slot
	var/list/dedicated_items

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
		TRAIT_SIDESTEPPER, //Adds The Sidestep Power to the splat wich allows to enter the Penumbra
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

	/datum/splat/werewolf/shifter/on_gain()
	. = ..()
	owner.set_species(/datum/species/human/shifter/homid)
	add_power(/datum/action/cooldown/power/gift/howling)
	if(HAS_TRAIT(owner, TRAIT_SIDESTEPPER))
		add_power(/datum/action/cooldown/power/gift/sidestep) //Crimson Grid Addition - A function wich checks for the Trait in the splat and adds the power to the player if they have it.
	COOLDOWN_START(src, passive_regrowth_cd, 8 MINUTES)

	RegisterSignal(owner, COMSIG_LIVING_DEATH, PROC_REF(revert_to_breed_form))

	/datum/splat/werewolf/shifter/on_lose_or_destroy()
	. = ..()
	clear_rage_effects() //CRIMSON GRID ADDITION - passive rage effects
	if(!QDELETED(owner))
		owner.set_species(/datum/species/human)

	remove_power(/datum/action/cooldown/power/gift/howling)
	remove_power(/datum/action/cooldown/power/gift/sidestep)//removes the power should they somehow loose their Shifter Status
	UnregisterSignal(owner, COMSIG_LIVING_DEATH)
