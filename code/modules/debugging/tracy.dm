/// The byond-tracy instance.
/// This is a GLOBAL_REAL because it is the VERY FIRST THING to initialize, even before the MC or GLOB.
GLOBAL_REAL(Tracy, /datum/tracy)

/datum/tracy
	/// Is byond-tracy enabled and running?
	VAR_FINAL/enabled = FALSE
	/// The error text, if initializing byond-tracy errored.
	VAR_FINAL/error
	/// A description of what / who enabled byond-tracy.
	VAR_FINAL/init_reason
	/// A path to the file containing the output trace, if any.
	VAR_FINAL/trace_path
	/// Whether the active trace file is already named with the round ID.
	VAR_FINAL/round_tagged = FALSE

/datum/tracy/New()
	if(!isnull(Tracy))
		CRASH("Attempted to initialize /datum/tracy when global.Tracy is already set!")
	Tracy = src

/datum/tracy/Destroy()
#ifndef OPENDREAM_REAL
	if(enabled)
		// CRIMSON EDIT START - use byond-runtime's byond_tracy_stop
		var/stop_error = call_ext(TRACY_DLL_PATH, "byond_tracy_stop")()
		if(stop_error)
			SEND_TEXT(world.log, "Error stopping byond-tracy: [stop_error]")
		enabled = FALSE
		// CRIMSON EDIT END
#endif
	return ..()

/// Returns a non-colliding `.utracy` path in `data/profiler/` tagged with `round_id`.
/datum/tracy/proc/get_round_trace_path(round_id)
	var/base = "data/profiler/round-[round_id]"
	var/candidate = "[base].utracy"
	var/copy = 1
	while(fexists(candidate) || fexists("[candidate].001"))
		candidate = "[base]-[++copy].utracy"
	return candidate

/// Refreshes `trace_path` from `byond_tracy_status()`.
/datum/tracy/proc/refresh_trace_path()
#ifndef OPENDREAM_REAL
	var/status_json = call_ext(TRACY_DLL_PATH, "byond_tracy_status")()
	if(!status_json)
		return
	var/list/status = json_decode(status_json)
	if(status?["path"])
		trace_path = status["path"]
#endif

/// Tries to initialize byond-tracy.
/datum/tracy/proc/enable(init_reason)
#ifndef OPENDREAM_REAL
	if(enabled)
		return TRUE
	src.init_reason = init_reason
	if(!fexists(TRACY_DLL_PATH))
		error = "[TRACY_DLL_PATH] not found"
		SEND_TEXT(world.log, "Error initializing byond-tracy: [error]")
		return FALSE

	// CRIMSON EDIT START - use byond-runtime's auxtools_init / byond_tracy_* exports
	var/init_result = call_ext(TRACY_DLL_PATH, "auxtools_init")()
	if(init_result != "SUCCESS")
		error = init_result
		SEND_TEXT(world.log, "Error initializing byond-tracy: [init_result]")
		return FALSE

	// GLOB might not even exist yet, because this can run in Genesis. this is like the only place you that should ever need `?.` on fucking GLOB itself
	var/start_path = GLOB?.round_id ? get_round_trace_path(GLOB.round_id) : ""
	var/start_error = call_ext(TRACY_DLL_PATH, "byond_tracy_start")(start_path, "", "")
	if(start_error && start_error != "a capture is already running")
		error = start_error
		SEND_TEXT(world.log, "Error starting byond-tracy: [start_error]")
		return FALSE

	enabled = TRUE
	if(start_path && !start_error)
		round_tagged = TRUE
	refresh_trace_path()
	if(start_error == "a capture is already running")
		SEND_TEXT(world.log, "byond-tracy already initialized ([trace_path ? "logfile: [trace_path]" : "no logfile"])")
	else
		SEND_TEXT(world.log, "byond-tracy initialized ([trace_path ? "logfile: [trace_path]" : "no logfile"])")
	return TRUE
	// CRIMSON EDIT END
#else
	error = "OpenDream not supported"
	return FALSE
#endif

/// Renames an active byond-tracy capture to include `round_id`.
/datum/tracy/proc/rename_for_round(round_id)
#ifndef OPENDREAM_REAL
	if(!enabled || !round_id)
		return FALSE
	if(round_tagged)
		return TRUE
	var/target_path = get_round_trace_path(round_id)
	var/move_error = call_ext(TRACY_DLL_PATH, "byond_tracy_move")(target_path)
	refresh_trace_path()
	if(move_error)
		SEND_TEXT(world.log, "Error moving byond-tracy logfile to [target_path]: [move_error]")
		return FALSE
	round_tagged = TRUE
	SEND_TEXT(world.log, "byond-tracy logfile moved to [trace_path]")
	return TRUE
#else
	return FALSE
#endif

/datum/tracy/vv_edit_var(var_name, var_value)
	return FALSE // no.

/datum/tracy/CanProcCall(procname)
	return FALSE // double no.
