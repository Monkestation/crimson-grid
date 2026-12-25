/datum/preferences/refresh_membership()
	. = ..()
	if(parent?.persistent_client?.is_donator())
		max_save_slots += CONFIG_GET(number/extra_save_slots_donator)

/datum/preference/text/headshot/is_valid(value)
	var/patreon_link = CONFIG_GET(string/patreon_link)
	var/twitch_link = CONFIG_GET(string/twitch_link)
	if(!usr?.client?.is_donator())
		// split into multiple lines for easier reading
		var/notice = "This is a donator exclusive feature, your headshot link will be applied but others will only be able to view it if you are a " + \
			"[patreon_link ? "<a href='[patreon_link]'>": ""]Patreon supporter[patreon_link ? "</a>": ""] or " + \
			"[twitch_link ? "<a href='[twitch_link]'>": ""]Twitch subscriber[twitch_link ? "</a>": ""]."
		to_chat(usr, span_boldnotice(notice))
	. = ..()

/datum/examine_panel/ui_data(mob/user)
	. = ..()
	if(.["headshot"] && !(holder?.client?.is_donator()))
		.["headshot"] = null

/datum/preference/toggle/twitch_public
	category = PREFERENCE_CATEGORY_GAME_PREFERENCES
	savefile_key = "twitch_public"
	savefile_identifier = PREFERENCE_PLAYER

/datum/preference/toggle/twitch_public/is_accessible(datum/preferences/preferences)
	if(preferences.parent?.persistent_client?.twitch?.access_rank < 1)
		return FALSE
	return ..()

/datum/preference/toggle/patreon_public
	category = PREFERENCE_CATEGORY_GAME_PREFERENCES
	savefile_key = "patreon_public"
	savefile_identifier = PREFERENCE_PLAYER

/datum/preference/toggle/patreon_public/is_accessible(datum/preferences/preferences)
	if(preferences.parent?.persistent_client?.patreon_access < 1)
		return FALSE
	return ..()
