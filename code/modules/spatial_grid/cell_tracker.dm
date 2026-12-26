/**
 * Spatial gridmap, cell tracking
 *
 * This datum exists to make the large, repeated "everything in some range" pattern faster
 * Rather then just refreshing against everything, we track all the cells in range of the passed in "window"
 * This lets us do entered/left logic, and make ordinarially quite expensive logic much cheaper
 *
 * Note: This system should not be used for things who have strict requirements about what is NOT in their processed entries
 * It should instead only be used for logic that only really cares about limiting how much gets "entered" in any one call
 * Because we apply this limitation, we can do things to make our code much less prone to unneeded work
 */
/datum/cell_tracker
	var/list/datum/spatial_grid_cell/member_cells = list()
	// Inner window
	// If a cell is inside this space, it will be entered into our membership list
	/// The height (y radius) of our inner window
	var/inner_window_x_radius
	/// The width (x radius) of our inner window
	var/inner_window_y_radius

	// Outer window
	// If a cell is outside this space, it will be removed from our memebership list
	// This effectively applies a grace window, to prevent moving back and forth across a border line causing issues
	/// The height (y radius) of our outer window
	var/outer_window_x_radius
	/// The width (x radius) of our outer window
	var/outer_window_y_radius
	/// Cached cell-index bounds from the last recalculate_cells() so same-window moves skip list work
	var/last_z
	var/last_inner_min_x
	var/last_inner_max_x
	var/last_inner_min_y
	var/last_inner_max_y
	var/last_outer_min_x
	var/last_outer_max_x
	var/last_outer_min_y
	var/last_outer_max_y

/// Accepts a width and height to use for this tracker
/// Also accepts the ratio to use between inner and outer window. Optional, defaults to 2
/datum/cell_tracker/New(width, height, inner_outer_ratio)
	set_bounds(width, height, inner_outer_ratio)
	return ..()

/datum/cell_tracker/Destroy(force)
	stack_trace("Attempted to delete a cell tracker. They don't hold any refs outside of cells, what are you doing")
	if(!force)
		return QDEL_HINT_LETMELIVE
	member_cells.Cut()
	return ..()

/// Takes a width and height, and uses them to set the inner window, and interpolate the outer window
/datum/cell_tracker/proc/set_bounds(width = 0, height = 0, ratio = 2)
	// We want to store these as radii, rather then width and height, since that's convineient for spatial grid code
	var/x_radius = CEILING(width, 2)
	var/y_radius = CEILING(height, 2)
	inner_window_x_radius = x_radius
	inner_window_y_radius = y_radius

	outer_window_x_radius = x_radius * ratio
	outer_window_y_radius = y_radius * ratio
	last_z = null

/// Returns a list of newly and formerly joined spatial grid managed objects of type [type] in the form list(new, old)
/// Takes the center of our window as input
/datum/cell_tracker/proc/recalculate_type_members(turf/center, type)
	var/list/new_and_old = recalculate_cells(center)

	var/list/new_members = list()
	var/list/former_members = list()
	/// Pull out all the new and old memebers we want
	switch(type)
		if(SPATIAL_GRID_CONTENTS_TYPE_CLIENTS)
			for(var/datum/spatial_grid_cell/cell as anything in new_and_old[1])
				new_members += cell.client_contents
			for(var/datum/spatial_grid_cell/cell as anything in new_and_old[2])
				former_members += cell.client_contents
		if(SPATIAL_GRID_CONTENTS_TYPE_HEARING)
			for(var/datum/spatial_grid_cell/cell as anything in new_and_old[1])
				new_members += cell.hearing_contents
			for(var/datum/spatial_grid_cell/cell as anything in new_and_old[2])
				former_members += cell.hearing_contents
		if(SPATIAL_GRID_CONTENTS_TYPE_ATMOS)
			for(var/datum/spatial_grid_cell/cell as anything in new_and_old[1])
				new_members += cell.atmos_contents
			for(var/datum/spatial_grid_cell/cell as anything in new_and_old[2])
				former_members += cell.atmos_contents

	return list(new_members, former_members)

/// Recalculates our member list, returns a list in the form list(new members, old members) for reaction
/// Accepts the turf to use as our "center"
/datum/cell_tracker/proc/recalculate_cells(turf/center)
	if(!center)
		CRASH("/datum/cell_tracker had an invalid location on refresh, ya done fucked")

	var/center_x = center.x
	var/center_y = center.y
	var/center_z = center.z
	var/cells_x = SSspatial_grid.cells_on_x_axis
	var/cells_y = SSspatial_grid.cells_on_y_axis

	var/inner_min_x = max(GET_SPATIAL_INDEX(center_x - inner_window_x_radius), 1)
	var/inner_max_x = min(GET_SPATIAL_INDEX(center_x + inner_window_x_radius), cells_x)
	var/inner_min_y = max(GET_SPATIAL_INDEX(center_y - inner_window_y_radius), 1)
	var/inner_max_y = min(GET_SPATIAL_INDEX(center_y + inner_window_y_radius), cells_y)

	var/same_window = (inner_window_x_radius == outer_window_x_radius && inner_window_y_radius == outer_window_y_radius)
	var/outer_min_x = same_window ? inner_min_x : max(GET_SPATIAL_INDEX(center_x - outer_window_x_radius), 1)
	var/outer_max_x = same_window ? inner_max_x : min(GET_SPATIAL_INDEX(center_x + outer_window_x_radius), cells_x)
	var/outer_min_y = same_window ? inner_min_y : max(GET_SPATIAL_INDEX(center_y - outer_window_y_radius), 1)
	var/outer_max_y = same_window ? inner_max_y : min(GET_SPATIAL_INDEX(center_y + outer_window_y_radius), cells_y)

	if(center_z == last_z \
		&& inner_min_x == last_inner_min_x && inner_max_x == last_inner_max_x \
		&& inner_min_y == last_inner_min_y && inner_max_y == last_inner_max_y \
		&& outer_min_x == last_outer_min_x && outer_max_x == last_outer_max_x \
		&& outer_min_y == last_outer_min_y && outer_max_y == last_outer_max_y)
		return list(null, null)

	last_z = center_z
	last_inner_min_x = inner_min_x
	last_inner_max_x = inner_max_x
	last_inner_min_y = inner_min_y
	last_inner_max_y = inner_max_y
	last_outer_min_x = outer_min_x
	last_outer_max_x = outer_max_x
	last_outer_min_y = outer_min_y
	last_outer_max_y = outer_max_y

	var/list/datum/spatial_grid_cell/inner_window = SSspatial_grid.get_cells_in_bounds(center, inner_window_x_radius, inner_window_y_radius)
	var/list/datum/spatial_grid_cell/outer_window = same_window ? inner_window : SSspatial_grid.get_cells_in_bounds(center, outer_window_x_radius, outer_window_y_radius)

	var/list/datum/spatial_grid_cell/new_cells = inner_window - member_cells
	// The outer window may contain cells we don't actually have, so we do it like this
	var/list/datum/spatial_grid_cell/old_cells = member_cells - outer_window

	member_cells -= old_cells
	member_cells += new_cells

	return list(new_cells, old_cells)
