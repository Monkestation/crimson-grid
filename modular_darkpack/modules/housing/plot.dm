/datum/home_plot
	var/plot_id
	var/layout_id
	var/layout_sig
	var/area/vtm/interior/home_plot/plot_area
	var/min_x
	var/min_y
	var/min_z
	var/max_x
	var/max_y
	var/max_z
	var/width = 0
	var/height = 0
	var/depth = 0
	var/list/turf/plot_turfs = list()
	var/valid = FALSE
	var/owner_ckey
	// Refusing saves while FALSE prevents overwriting a survey with an empty plot.
	var/home_loaded = FALSE
	var/list/last_meta
	var/busy = FALSE
	var/turf/return_turf
	var/list/fixture_turfs = list()
	COOLDOWN_DECLARE(save_cd)
	var/list/baseline_decor = list()

/datum/home_plot/New(area/vtm/interior/home_plot/plot_area)
	src.plot_area = plot_area
	plot_id = ckey(plot_area.plot_id || replacetext("[plot_area.type]", "/", "_"))
	layout_id = ckey(plot_area.layout_id || plot_id)
	valid = compute_bounds() && find_fixtures()
	if(valid)
		layout_sig = compute_layout_signature()

/datum/home_plot/Destroy()
	plot_area = null
	return_turf = null
	fixture_turfs = null
	plot_turfs = null
	return ..()

/datum/home_plot/proc/compute_bounds()
	min_x = world.maxx
	min_y = world.maxy
	min_z = world.maxz
	max_x = max_y = max_z = 1
	plot_turfs = list()
	for(var/turf/T in plot_area)
		min_x = min(min_x, T.x)
		min_y = min(min_y, T.y)
		min_z = min(min_z, T.z)
		max_x = max(max_x, T.x)
		max_y = max(max_y, T.y)
		max_z = max(max_z, T.z)
		plot_turfs += T
	if(!length(plot_turfs))
		stack_trace("home plot '[plot_id]' covers no turfs.")
		return FALSE
	width = max_x - min_x + 1
	height = max_y - min_y + 1
	depth = max_z - min_z + 1
	if(width < HOME_MIN_DIMENSION || height < HOME_MIN_DIMENSION)
		stack_trace("home plot '[plot_id]' is [width]x[height], under the HOME_MIN_DIMENSION of [HOME_MIN_DIMENSION].")
		return FALSE
	if(width > HOME_MAX_DIMENSION || height > HOME_MAX_DIMENSION)
		stack_trace("home plot '[plot_id]' is [width]x[height], over the HOME_MAX_DIMENSION of [HOME_MAX_DIMENSION].")
		return FALSE
	return TRUE

/datum/home_plot/proc/find_fixtures()
	var/turf/fallback
	for(var/turf/T as anything in plot_turfs)
		// Console tile is always a fixture so loads do not delete the console, and it is blacklisted from saves.
		if(!(locate(/obj/effect/landmark/home_plot_fixture) in T) && !(locate(/obj/machinery/home_plot_console) in T))
			continue
		fixture_turfs[T] = TRUE
		fallback ||= T
		if(!return_turf && !T.is_blocked_turf(exclude_mobs = TRUE))
			return_turf = T
	return_turf ||= fallback
	if(!return_turf)
		stack_trace("home plot '[plot_id]' has no /obj/effect/landmark/home_plot_fixture. Put one on the front door tile.")
		return FALSE
	return TRUE

// Relative to min corner and sorted so plots with identical shape and fixtures in different map spots match.
/datum/home_plot/proc/compute_layout_signature()
	var/list/cells = list()
	for(var/turf/T as anything in plot_turfs)
		cells += "[T.x - min_x],[T.y - min_y],[T.z - min_z][fixture_turfs[T] ? "f" : ""]"
	sortTim(cells, GLOBAL_PROC_REF(cmp_text_asc))
	return md5(cells.Join(";"))

/datum/home_plot/proc/save_path(ckey)
	return "[HOME_PLOT_SAVE_DIR]/[ckey(ckey)]/[layout_id].dmm"

/datum/home_plot/proc/meta_path(ckey)
	return "[HOME_PLOT_SAVE_DIR]/[ckey(ckey)]/[layout_id].json"

// Passing obj_blacklist replaces writer defaults, so retain decals/landmarks (except fixture landmarks) explicitly.
/datum/home_plot/proc/save_blacklist()
	var/static/list/blacklist
	if(!blacklist)
		var/list/keep = typecacheof(list(/obj/effect/decal, /obj/effect/turf_decal, /obj/effect/landmark)) - typecacheof(list(/obj/effect/landmark/home_plot_fixture))
		blacklist = typecacheof(list(/obj/effect, /obj/projectile, /obj/machinery/home_plot_console)) - keep
	return blacklist

/datum/home_plot/proc/snapshot_pristine()
	var/text = write_map(min_x, min_y, min_z, max_x, max_y, max_z, save_flag = HOME_PLOT_SAVE_FLAGS, obj_blacklist = save_blacklist(), limit_to_area = plot_area)
	if(length(text))
		SShome_plots.home_plot_write_file("[HOME_PLOT_PRISTINE_DIR]/[plot_id].dmm", text)

/datum/home_plot/proc/count_savable()
	var/count = 0
	for(var/turf/T as anything in plot_turfs)
		if(fixture_turfs[T])
			continue
		for(var/atom/movable/AM as anything in T.contents)
			if(isobserver(AM) || ismob(AM))
				continue
			count += length(SShome_plots.home_collect_contents(AM))
	return count

/datum/home_plot/proc/save_home(mob/user)
	if(!valid || !owner_ckey || busy)
		return FALSE
	if(!home_loaded)
		to_chat(user, span_warning("Unfold your residence before saving. Saving now would overwrite your survey with an empty plot."))
		return FALSE
	if(!COOLDOWN_FINISHED(src, save_cd))
		to_chat(user, span_warning("The registry is still filing the last survey. Try again in [CEILING(COOLDOWN_TIMELEFT(src, save_cd) / 10, 1)] seconds."))
		return FALSE
	var/object_count = count_savable()
	if(object_count > HOME_MAX_OBJECTS)
		to_chat(user, span_warning("This residence holds [object_count] objects. The registry will not file more than [HOME_MAX_OBJECTS]. Clear some out first."))
		return FALSE
	busy = TRUE
	var/text = write_map(min_x, min_y, min_z, max_x, max_y, max_z, save_flag = HOME_PLOT_SAVE_FLAGS, obj_blacklist = save_blacklist(), limit_to_area = plot_area)
	if(!length(text))
		busy = FALSE
		stack_trace("write_map returned nothing for home plot '[plot_id]'.")
		to_chat(user, span_warning("The registry failed to take a survey. Nothing was saved."))
		return FALSE
	SShome_plots.home_plot_write_file(save_path(owner_ckey), text)
	var/list/meta = list(
		"version" = HOME_SAVE_VERSION,
		"saved_at" = time2text(world.realtime, "YYYY-MM-DD hh:mm"),
		"objects" = object_count,
		"width" = width,
		"height" = height,
		"depth" = depth,
		"layout" = layout_sig,
	)
	SShome_plots.home_plot_write_file(meta_path(owner_ckey), json_encode(meta))
	last_meta = meta
	COOLDOWN_START(src, save_cd, CONFIG_GET(number/home_plot_save_cooldown) * (1 SECONDS))
	busy = FALSE
	log_game("HOME PLOT: [key_name(user)] saved plot [plot_id] ([object_count] objects).")
	return TRUE

/datum/home_plot/proc/load_home(use_pristine = FALSE)
	if(!valid || busy)
		return FALSE
	var/path
	if(use_pristine)
		path = "[HOME_PLOT_PRISTINE_DIR]/[plot_id].dmm"
	else
		if(!owner_ckey)
			return FALSE
		path = save_path(owner_ckey)
		if(!fexists(path))
			home_loaded = TRUE
			return TRUE
		var/list/meta = read_meta(owner_ckey)
		if(!meta_matches(meta))
			log_game("HOME PLOT: refusing to load plot [plot_id] for [owner_ckey]: save metadata missing, wrong version, wrong size, or wrong layout.")
			return FALSE
		last_meta = meta
	if(!fexists(path))
		return FALSE

	var/datum/map_template/home_plot_save/template = new(path)
	if(template.width != width || template.height != height)
		log_game("HOME PLOT: [path] is [template.width]x[template.height] but plot [plot_id] is [width]x[height]. Not loading.")
		qdel(template)
		return FALSE

	busy = TRUE
	// Snapshot pre-existing fixture contents so duplicates introduced by the template can be pruned.
	var/list/original_fixtures = list()
	for(var/turf/T as anything in fixture_turfs)
		for(var/atom/movable/AM as anything in T.contents)
			original_fixtures[AM] = TRUE
	clear_plot()
	var/turf/origin = locate(min_x, min_y, min_z)
	var/loaded = template.load(origin)
	qdel(template)
	if(loaded)
		finish_load(original_fixtures, mark_furnishing = !use_pristine)
		home_loaded = !use_pristine
	busy = FALSE
	return !!loaded

/datum/home_plot/proc/read_meta(ckey)
	var/path = meta_path(ckey)
	if(!fexists(path))
		return null
	var/list/meta = safe_json_decode(file2text(path))
	return islist(meta) ? meta : null

/datum/home_plot/proc/meta_matches(list/meta)
	if(!meta)
		return FALSE
	// Legacy saves without a "layout" field pass on dimensions alone.
	if(meta["layout"] && meta["layout"] != layout_sig)
		return FALSE
	return meta["version"] == HOME_SAVE_VERSION && meta["width"] == width && meta["height"] == height && meta["depth"] == depth

/datum/home_plot/proc/clear_plot()
	for(var/turf/T as anything in plot_turfs)
		if(fixture_turfs[T])
			continue
		for(var/atom/movable/AM as anything in T.contents.Copy())
			if(QDELETED(AM) || isobserver(AM) || AM.invisibility == INVISIBILITY_ABSTRACT)
				continue
			if(isliving(AM))
				var/mob/living/resident = AM
				if(resident.client || resident.mind)
					resident.forceMove(return_turf)
					continue
			if(isitem(AM))
				continue
			qdel(AM)

/datum/home_plot/proc/finish_load(list/original_fixtures, mark_furnishing)
	for(var/turf/T as anything in plot_turfs)
		if(T.loc != plot_area)
			T.change_area(T.loc, plot_area)
		if(fixture_turfs[T])
			for(var/atom/movable/AM as anything in T.contents.Copy())
				if(!original_fixtures[AM] && !isobserver(AM) && !(isliving(AM) && (AM:client || AM:mind)))
					qdel(AM)
			continue
		if(!mark_furnishing)
			continue
		for(var/atom/movable/AM as anything in T.contents)
			if(isobserver(AM) || (isliving(AM) && (AM:client || AM:mind)))
				continue
			for(var/atom/movable/thing as anything in SShome_plots.home_collect_contents(AM))
				ADD_TRAIT(thing, TRAIT_HOME_FURNISHING, HOME_FURNISHING_TRAIT)

/datum/home_plot/proc/claim(mob/user)
	if(owner_ckey || busy || !user?.ckey)
		return FALSE
	if(SShome_plots.plots_owned_by(user.ckey) >= CONFIG_GET(number/home_plots_per_account))
		to_chat(user, span_warning("Your account already holds the most residences it may."))
		return FALSE
	owner_ckey = user.ckey
	SShome_plots.save_owner_index()
	log_game("HOME PLOT: [key_name(user)] claimed plot [plot_id].")
	load_home()
	return TRUE

// Deletes owner save files for this layout_id; shared layouts affect all plots with the same layout_id.
/datum/home_plot/proc/abandon(mob/user)
	if(!owner_ckey || busy)
		return FALSE
	var/old_owner = owner_ckey
	fdel(save_path(old_owner))
	fdel(meta_path(old_owner))
	owner_ckey = null
	last_meta = null
	SShome_plots.save_owner_index()
	log_game("HOME PLOT: [key_name(user)] abandoned plot [plot_id] (was [old_owner]).")
	return load_home(use_pristine = TRUE)


/// type = count of catalog objects standing in this plot (top level of each tile).
/datum/home_plot/proc/count_decor()
	var/list/counts = list()
	SShome_plots.init_decor_catalog()
	for(var/turf/T as anything in plot_turfs)
		for(var/obj/O in T)
			if(SShome_plots.decor_by_type[O.type])
				counts[O.type] += 1
	return counts

/// Standing copies of this type minus the ones the map shipped with.
/datum/home_plot/proc/placed_decor_count(item_path)
	return max(0, (count_decor()[item_path] || 0) - (baseline_decor[item_path] || 0))

/datum/home_plot/proc/place_decor(mob/user, turf/target, decor_id)
	if(!valid || busy || !user?.ckey || owner_ckey != user.ckey)
		return FALSE
	if(!home_loaded)
		to_chat(user, span_warning("Unfold your residence before decorating it."))
		return FALSE
	if(!SShome_plots.all_plots_loaded(owner_ckey))
		to_chat(user, span_warning("Unfold every residence you hold before decorating."))
		return FALSE
	var/datum/home_decor_entry/entry = SShome_plots.get_decor(decor_id)
	if(!entry)
		return FALSE
	if(!target || target.loc != plot_area || fixture_turfs[target])
		to_chat(user, span_warning("Decor can only go inside your own residence, away from the front door."))
		return FALSE
	if(SShome_plots.decor_available(owner_ckey, entry) <= 0)
		to_chat(user, span_warning("You have none of those left to place."))
		return FALSE
	if(count_savable() >= HOME_MAX_OBJECTS)
		to_chat(user, span_warning("This residence is full. The registry will not file more than [HOME_MAX_OBJECTS] objects."))
		return FALSE
	var/obj/thing = new entry.item_path(target)
	if(thing.density && target.is_blocked_turf(exclude_mobs = TRUE, source_atom = thing))
		qdel(thing)
		to_chat(user, span_warning("Something is in the way."))
		return FALSE
	thing.setDir(user.dir)
	if(entry.anchor && !thing.anchored)
		thing.set_anchored(TRUE)
	// Same trait finish_load applies, so the front door treats it as part of the residence.
	ADD_TRAIT(thing, TRAIT_HOME_FURNISHING, HOME_FURNISHING_TRAIT)
	log_game("HOME PLOT: [key_name(user)] placed [entry.id] in plot [plot_id].")
	return TRUE

/// Putting decor away needs no bookkeeping: stock is derived from what is standing.
/datum/home_plot/proc/remove_decor(mob/user, atom/target)
	if(!valid || busy || !user?.ckey || owner_ckey != user.ckey)
		return FALSE
	if(!SShome_plots.decor_by_type[target.type])
		to_chat(user, span_warning("That is not decor from the registry."))
		return FALSE
	var/turf/T = get_turf(target)
	if(!T || T.loc != plot_area || fixture_turfs[T])
		return FALSE
	for(var/atom/movable/AM as anything in target.contents)
		AM.forceMove(T)
	qdel(target)
	return TRUE
