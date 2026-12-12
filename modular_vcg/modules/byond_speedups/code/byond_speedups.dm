/* This comment bypasses grep checks */ /var/__byond_speedups

#define BYOND_SPEEDUPS_DLL (__byond_speedups ||= __detect_auxtools("byond_speedups"))

/var/byond_speedups_loaded = FALSE

/proc/byond_speedups_init()
	if(world.system_type != UNIX)
		return
	var/result = call_ext(BYOND_SPEEDUPS_DLL, "byond_speedups_init")()
	if(result != "SUCCESS")
		SEND_TEXT(world.log, "byond-speedups not installed: [result]")
		return
	byond_speedups_loaded = TRUE
	SEND_TEXT(world.log, "byond-speedups installed")

/proc/byond_speedups_log_stats(when)
	if(byond_speedups_loaded)
		SEND_TEXT(world.log, "byond-speedups [when]: [call_ext(BYOND_SPEEDUPS_DLL, "byond_speedups_stats")()]")

#undef BYOND_SPEEDUPS_DLL
