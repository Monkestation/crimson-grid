GLOBAL_VAR_INIT(client_update_throttle, TRUE)

/client
	var/map_update_divisor = 1

/proc/disable_client_update_throttle()
	GLOB.client_update_throttle = FALSE
	SSclient_update_rate.fire()

/proc/enable_client_update_throttle()
	GLOB.client_update_throttle = TRUE

SUBSYSTEM_DEF(client_update_rate)
	name = "Client Update Rate"
	wait = 0.5 SECONDS
	priority = FIRE_PRIORITY_SERVER_MAINT
	runlevels = RUNLEVEL_LOBBY | RUNLEVELS_DEFAULT

/datum/controller/subsystem/client_update_rate/Initialize()
	if(!byond_speedups_loaded)
		ss_flags |= SS_NO_FIRE
		return SS_INIT_NO_NEED
	RegisterSignal(SSdcs, COMSIG_GLOB_MOB_LOGGED_IN, PROC_REF(on_mob_logged_in))
	return SS_INIT_SUCCESS

/datum/controller/subsystem/client_update_rate/fire(resumed)
	for(var/client/player as anything in GLOB.clients)
		update_client(player)

/datum/controller/subsystem/client_update_rate/proc/on_mob_logged_in(datum/source, mob/logged_in)
	SIGNAL_HANDLER
	if(logged_in.client)
		update_client(logged_in.client)

/datum/controller/subsystem/client_update_rate/proc/update_client(client/player)
	if(QDELETED(player))
		return
	var/divisor = get_divisor(player)
	if(divisor == player.map_update_divisor)
		return
	var/error = byond_speedups_set_client_update_divisor(player, divisor)
	if(error)
		GLOB.client_update_throttle = FALSE
		CRASH("couldn't set [player.ckey]'s divisor to [divisor]: [error]")
	player.map_update_divisor = divisor

/datum/controller/subsystem/client_update_rate/proc/get_divisor(client/player)
	if(!GLOB.client_update_throttle)
		return 1
	if(isnewplayer(player.mob) || player.is_afk())
		return 4
	if(isobserver(player.mob))
		return 2
	return 1
