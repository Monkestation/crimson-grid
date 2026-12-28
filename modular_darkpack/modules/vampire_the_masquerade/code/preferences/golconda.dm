/datum/preference/toggle/golconda
	category = PREFERENCE_CATEGORY_MANUALLY_RENDERED
	savefile_key = "golconda"
	savefile_identifier = PREFERENCE_CHARACTER
	can_randomize = FALSE
	default_value = FALSE
	//I'm running purely off of core here, otherwise we'll be bogged in interpretations for the rest of time.
	ttrpg_sources = list(/datum/source_book/vtm20 = 299)

/datum/preference/toggle/golconda/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	if(value)
		target.set_golconda(value)

/mob/living/proc/can_set_golconda()
	if(is_enlightenment())
		return FALSE
	if((st_get_stat(STAT_MORALITY) >= 7) && (st_get_stat(STAT_CONSCIENCE) >= 4))
		return TRUE
	return FALSE

/mob/living/proc/set_golconda(value, datum/preferences/preferences)
	if(value && can_set_golconda())
		add_traits(list(TRAIT_GOLCONDA, TRAIT_FRENZY_IMMUNE), INNATE_TRAIT)
	else
		value = FALSE
		remove_traits(list(TRAIT_GOLCONDA, TRAIT_FRENZY_IMMUNE), INNATE_TRAIT)

	if(preferences)
		var/fail_to_save_reason = cant_save_midround_reason()
		preferences.write_preference_midround(GLOB.preference_entries[/datum/preference/toggle/golconda], value, src, fail_to_save_reason)
