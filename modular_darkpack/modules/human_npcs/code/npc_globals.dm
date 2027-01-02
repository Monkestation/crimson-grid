/// All human NPCs, living or dead
GLOBAL_LIST_EMPTY(human_npc_list)
/// All living human NPCs
GLOBAL_LIST_EMPTY(alive_human_npc_list)


/// Landmarks that NPCs will spawn at
GLOBAL_LIST_EMPTY(npc_spawn_points)
/// Spatial buckets of /obj/effect/landmark/npcbeacon per z-level: z -> alist(bucket_key -> list(beacons))
GLOBAL_ALIST_EMPTY(npc_beacons)
/// Humans currently flagged with warrant = TRUE
GLOBAL_LIST_EMPTY(wanted_humans)


/// Assoc list of npc social rolls by paths: instances
GLOBAL_LIST_INIT_TYPED(npc_social_roles, /datum/socialrole, init_subtypes_w_path_keys(/datum/socialrole, list()))
