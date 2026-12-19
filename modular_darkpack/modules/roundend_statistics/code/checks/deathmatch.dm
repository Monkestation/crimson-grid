/// deathmatch games played this round, an alist of player key -> games
GLOBAL_ALIST_EMPTY(roundend_deathmatch_players)
/// deathmatch games won this round, an alist of player key -> wins
GLOBAL_ALIST_EMPTY(roundend_deathmatch_wins)

/// who played deathmatch, sorted by wins and then games played
/datum/roundend_check/deathmatch
	category = ROUNDEND_CATEGORY_DEATHMATCH
	/// most players we list
	var/max_shown = 5

/datum/roundend_check/deathmatch/summarize()
	var/list/player_keys = sortTim(assoc_to_keys(GLOB.roundend_deathmatch_players), GLOBAL_PROC_REF(cmp_roundend_deathmatch_dsc))
	if(length(player_keys) > max_shown)
		player_keys.Cut(max_shown + 1)
	var/list/lines = list()
	for(var/player_key in player_keys)
		var/played = GLOB.roundend_deathmatch_players[player_key]
		var/won = LAZYACCESS(GLOB.roundend_deathmatch_wins, player_key)
		lines += "[roundend_name(player_key)] fought in deathmatch [played] time\s and [won ? "claimed victory [won] time\s" : "never once claimed victory"]."
	return lines

/// sorts player keys by deathmatch wins, then games played
/proc/cmp_roundend_deathmatch_dsc(key_a, key_b)
	return (LAZYACCESS(GLOB.roundend_deathmatch_wins, key_b) - LAZYACCESS(GLOB.roundend_deathmatch_wins, key_a)) || (GLOB.roundend_deathmatch_players[key_b] - GLOB.roundend_deathmatch_players[key_a])
