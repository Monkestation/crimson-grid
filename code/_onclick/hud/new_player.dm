/// Minimal HUD for lobby players (/mob/dead/new_player).
/// Avoids spinning up the full multi-z plane master stack until/unless the lobby background is made transparent.
/datum/hud/new_player
	needs_health_indicator = FALSE
	uses_game_planes = FALSE

/datum/hud/new_player/New(mob/owner)
	if(GLOB.lobby_background_transparent && !owner?.client?.prefs?.read_preference(/datum/preference/toggle/disable_lobby_transparency))
		uses_game_planes = TRUE
	return ..()

/datum/hud/new_player/setup_main_planes()
	if(uses_game_planes)
		return ..()
	var/datum/plane_master_group/main/lobby/lobby_group = new(PLANE_GROUP_MAIN)
	lobby_group.attach_to(src)

/// Upgrades a minimal lobby HUD to the full multi-z game plane stack.
/datum/hud/new_player/proc/enable_full_planes()
	if(uses_game_planes)
		return
	uses_game_planes = TRUE
	var/datum/plane_master_group/old_group = master_groups[PLANE_GROUP_MAIN]
	qdel(old_group)
	setup_main_planes()
	mymob?.canon_client?.eye_parallax?.check_parallax()
	mymob?.sync_lighting_plane_cutoff()
	mymob?.update_client_colour()
	show_hud(hud_version)
