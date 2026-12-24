PROCESSING_SUBSYSTEM_DEF(turf_fire)
	name = "Turf Fire"
	runlevels = RUNLEVEL_GAME | RUNLEVEL_POSTGAME
	wait = 1 SECONDS

	/// Turf fires and burning humans visible to NPC searches on each level.
	var/alist/fire_counts_by_z = alist()
	var/alist/fires_by_z = alist()
	var/alist/fire_levels = alist()

/datum/controller/subsystem/processing/turf_fire/proc/track_fire(atom/movable/source)
	RegisterSignal(source, COMSIG_MOVABLE_Z_CHANGED, PROC_REF(on_fire_z_changed))
	RegisterSignal(source, COMSIG_QDELETING, PROC_REF(untrack_fire))
	on_fire_z_changed(source, null, get_turf(source))

/datum/controller/subsystem/processing/turf_fire/proc/untrack_fire(atom/movable/source)
	SIGNAL_HANDLER
	UnregisterSignal(source, list(COMSIG_MOVABLE_Z_CHANGED, COMSIG_QDELETING))
	on_fire_z_changed(source, null, null)

/datum/controller/subsystem/processing/turf_fire/proc/on_fire_z_changed(atom/movable/source, turf/old_turf, turf/new_turf)
	SIGNAL_HANDLER
	var/previous_level = fire_levels[source]
	if(previous_level)
		fire_counts_by_z[previous_level] -= 1
		LAZYREMOVE(fires_by_z[previous_level], source)
	if(new_turf)
		fire_levels[source] = new_turf.z
		fire_counts_by_z[new_turf.z] += 1
		LAZYADD(fires_by_z[new_turf.z], source)
	else
		fire_levels -= source
