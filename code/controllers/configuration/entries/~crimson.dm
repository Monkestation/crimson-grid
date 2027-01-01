// ------------- config.txt -------------
/datum/config_entry/string/discord_link
	config_entry_value = "We forgot to set the server's discord link in config.txt"

/datum/config_entry/string/patreon_link

/datum/config_entry/string/twitch_link

/datum/config_entry/number/extra_save_slots_donator
	default = 10


// ------------- dbconfig.txt -------------

/// Cross DB if its enabled.
/datum/config_entry/flag/sql_enabled_cross // for sql switching
	protection = CONFIG_ENTRY_LOCKED

/datum/config_entry/string/feedback_database_cross
	default = "crimsongrid"
	protection = CONFIG_ENTRY_LOCKED | CONFIG_ENTRY_HIDDEN


/datum/config_entry/flag/whitelist_allow_donators

/datum/config_entry/flag/disable_mechcomp_interaction_items

/datum/config_entry/flag/disable_mechcomp_interaction_storage

/datum/config_entry/str_list/blacklist_mechcomp_interaction

/datum/config_entry/str_list/blacklist_mechcomp_interaction/ValidateAndSet(str_val)
	. = ..()
	if(!.)
		return
	var/list/config_entry_value = src.config_entry_value
	var/list/list_values = config_entry_value.Copy()
	config_entry_value.Cut()
	for(var/path_to_blacklist in list_values)
		var/path = text2path(trimtext(path_to_blacklist))
		if(isnull(path))
			log_config("Warning: invalid typepath [path_to_blacklist] in BLACKLIST_MECHCOMP_INTERACTION")
			continue
		for(var/current_path in typesof(path))
			config_entry_value[current_path] = TRUE
