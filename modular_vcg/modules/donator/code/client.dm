/datum/persistent_client
	///Our twitch access rank
	var/patreon_access = ACCESS_NO_RANK
	/// Twitch subscription data for this player.
	var/datum/twitch_data/twitch

/client/proc/is_donator()
	return persistent_client.patreon_access >= ACCESS_ASSISTANT_RANK || persistent_client.twitch?.has_access(TWITCH_SUB_TIER_1)

/datum/persistent_client/proc/is_donator()
	return patreon_access >= ACCESS_ASSISTANT_RANK || twitch?.has_access(TWITCH_SUB_TIER_1)

///Update our patreon access to its correct value from the DB, mostly its own proc for the sake of admins
/datum/persistent_client/proc/update_patreon_access()
	if(!SSdbcore.IsConnected())
		patreon_access = ACCESS_NUKIE_RANK
	else
		var/datum/db_query/query_get_key = SSdbcore.NewQuery("SELECT patreon_key, patreon_rank FROM [format_table_name("player")] WHERE ckey = :ckey", list("ckey" = client?.ckey))
		var/raw_rank = NO_RANK
		if(query_get_key.warn_execute())
			if(query_get_key.NextRow())
				raw_rank = query_get_key.item[2]
				if(raw_rank == "UNSUBBED2")
					raw_rank = NO_RANK
		qdel(query_get_key)
		switch(raw_rank)
			if(THANKS_RANK)
				patreon_access = ACCESS_THANKS_RANK
			if(ASSISTANT_RANK)
				patreon_access = ACCESS_ASSISTANT_RANK
			if(COMMAND_RANK)
				patreon_access = ACCESS_COMMAND_RANK
			if(TRAITOR_RANK)
				patreon_access = ACCESS_TRAITOR_RANK
			if(NUKIE_RANK, OLD_NUKIE_RANK, NUKIE_PREMIUM_RANK, ANOTHER_PREMIUM_RANK)
				patreon_access = ACCESS_NUKIE_RANK

/datum/persistent_client/New(ckey, client)
	. = ..()
	update_patreon_access()

	twitch = new(ckey, src)

//I cannot be arsed to give this its own file
/datum/admins/associate(client/client)
	. = ..()
	client?.persistent_client?.patreon_access = ACCESS_NUKIE_RANK //admins can just VV themselves anyway so they get full access


///This proc exists solely for places where client may not be set yet(within connection logic), it should be used no where else
/proc/get_patreon_rank(ckey, raw = FALSE)
	var/datum/persistent_client/cached_client = GLOB.persistent_clients_by_ckey[ckey]
	if(!isnull(cached_client))
		return cached_client.patreon_access

	var/datum/db_query/query_get_key = SSdbcore.NewQuery("SELECT patreon_rank FROM [format_table_name("player")] WHERE ckey = :ckey", list("ckey" = ckey))
	var/owned_rank = NO_RANK
	var/access_rank = ACCESS_NO_RANK
	if(query_get_key.warn_execute())
		if(query_get_key.NextRow())
			owned_rank = query_get_key.item[1]
			if(owned_rank == "UNSUBBED2")
				owned_rank = NO_RANK
	qdel(query_get_key)

	if(!raw)
		switch(owned_rank)
			if(THANKS_RANK)
				access_rank =  ACCESS_THANKS_RANK
			if(ASSISTANT_RANK)
				access_rank =  ACCESS_ASSISTANT_RANK
			if(COMMAND_RANK)
				access_rank =  ACCESS_COMMAND_RANK
			if(TRAITOR_RANK)
				access_rank =  ACCESS_TRAITOR_RANK
			if(NUKIE_RANK, OLD_NUKIE_RANK, NUKIE_PREMIUM_RANK, ANOTHER_PREMIUM_RANK)
				access_rank =  ACCESS_NUKIE_RANK

	return raw ? owned_rank : access_rank
