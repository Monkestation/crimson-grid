/obj/effect/landmark/npc_spawn_point
	icon = 'modular_darkpack/modules/deprecated/icons/effects/landmarks_static.dmi'
	icon_state = "spawn"

/obj/effect/landmark/npc_spawn_point/Initialize(mapload)
	. = ..()
	GLOB.npc_spawn_points += src

/obj/effect/landmark/npc_spawn_point/Destroy(force)
	GLOB.npc_spawn_points -= src
	. = ..()


/obj/effect/landmark/npcbeacon
	name = "NPC landmark"
	icon_state = "x3"
	var/beacon_z
	var/beacon_bucket

/obj/effect/landmark/npcbeacon/Initialize(mapload)
	. = ..()
	register_beacon_bucket(get_turf(src))

/obj/effect/landmark/npcbeacon/Destroy(force)
	unregister_beacon_bucket()
	. = ..()

/obj/effect/landmark/npcbeacon/Moved(atom/old_loc, movement_dir, forced, list/old_locs, momentum_change = TRUE)
	. = ..()
	if(!QDELETED(src))
		register_beacon_bucket(get_turf(src))

/obj/effect/landmark/npcbeacon/proc/register_beacon_bucket(turf/tile)
	if(!tile)
		unregister_beacon_bucket()
		return
	var/new_bucket = (round(tile.x / AI_MAX_PATH_LENGTH) * 1024) + round(tile.y / AI_MAX_PATH_LENGTH)
	if(beacon_z == tile.z && beacon_bucket == new_bucket)
		return
	unregister_beacon_bucket()
	var/alist/z_buckets = GLOB.npc_beacons[tile.z]
	if(!z_buckets)
		z_buckets = alist()
		GLOB.npc_beacons[tile.z] = z_buckets
	LAZYADD(z_buckets[new_bucket], src)
	beacon_z = tile.z
	beacon_bucket = new_bucket

/obj/effect/landmark/npcbeacon/proc/unregister_beacon_bucket()
	if(!beacon_z)
		return
	var/alist/z_buckets = GLOB.npc_beacons[beacon_z]
	if(z_buckets)
		LAZYREMOVE(z_buckets[beacon_bucket], src)
	beacon_z = null
	beacon_bucket = null

/obj/effect/landmark/ai_avoid_turf
	name = "AI avoidant turf landmark"
	icon_state = "x"
	can_astar_pass = CANASTARPASS_ALWAYS_PROC

// We want NPCs avoiding crossing these unless they're actively chasing someone.
/obj/effect/landmark/ai_avoid_turf/CanAStarPass(to_dir, datum/can_pass_info/pass_info)
	var/mob/living/living_npc = pass_info.requester_ref?.resolve()
	if(!has_npc_controller(living_npc))
		return TRUE
	if(!living_npc.ai_controller.blackboard[BB_CURRENT_TARGET] && !living_npc.ai_controller.blackboard[BB_CURRENT_FLEE_TARGET])
		return FALSE
	return TRUE
