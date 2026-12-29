/datum/preference/choiced/skin_tone
	savefile_key = "skin_tone"
	savefile_identifier = PREFERENCE_CHARACTER
	category = PREFERENCE_CATEGORY_SECONDARY_FEATURES
	relevant_inherent_trait = TRAIT_USES_SKINTONES

// DARKPACK EDIT CHANGE START - (Skin tones)
/datum/preference/choiced/skin_tone/init_possible_values()
	return GLOB.skin_tones + GLOB.kindred_skin_tones

/datum/preference/choiced/skin_tone/create_default_value()
	return pick(GLOB.skin_tones)

/datum/preference/choiced/skin_tone/is_valid(value, datum/preferences/preferences)
	. = ..()
	if(!.)
		return .
	var/splat_pref = preferences.read_preference(/datum/preference/choiced/splats)
	if(ispath(splat_pref, /datum/splat/vampire/kindred))
		return .
	return !(value in GLOB.kindred_skin_tones)
// DARKPACK EDIT CHANGE END

/datum/preference/choiced/skin_tone/compile_constant_data()
	var/list/data = ..()

	data[CHOICED_PREFERENCE_DISPLAY_NAMES] = GLOB.skin_tone_names

	var/list/to_hex = list()
	for (var/choice in get_choices())
		var/hex_value = skintone2hex(choice)
		var/list/hsl = rgb2num(hex_value, COLORSPACE_HSL)

		to_hex[choice] = list(
			"lightness" = hsl[3],
			"value" = hex_value,
		)

	data["to_hex"] = to_hex

	return data

/datum/preference/choiced/skin_tone/apply_to_human(mob/living/carbon/human/target, value, datum/preferences/preferences)
	// DARKPACK EDIT ADD START - (Skin tones)
	var/splat_pref = preferences.read_preference(/datum/preference/choiced/splats)
	if(!ispath(splat_pref, /datum/splat/vampire/kindred) && (value in GLOB.kindred_skin_tones))
		preferences.write_preference(src, create_default_value())
	// DARKPACK EDIT ADD END
	target.skin_tone = value
