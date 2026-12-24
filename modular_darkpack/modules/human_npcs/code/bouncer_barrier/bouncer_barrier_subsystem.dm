SUBSYSTEM_DEF(bouncer_barriers)
	name = "Bouncer Barrier"
	ss_flags = SS_NO_FIRE
	init_order = INIT_ORDER_BARRIER
	var/barriers_enabled = TRUE

	///List of vip barriers
	var/list/datum/vip_barrier_perm/vip_barrier_perms = list()


/datum/controller/subsystem/bouncer_barriers/Initialize()
	for(var/obj/effect/vip_barrier/barrier as anything in subtypesof(/obj/effect/vip_barrier))
		var/barrier_id = barrier::protected_zone_id
		if(!vip_barrier_perms?[barrier_id])
			vip_barrier_perms[barrier_id] = new /datum/vip_barrier_perm(barrier_id)
	return SS_INIT_SUCCESS
