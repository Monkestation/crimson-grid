/// Datum tracker for storage UI
/datum/storage_interface
	/// UI elements for this theme
	var/atom/movable/screen/close/closer
	var/atom/movable/screen/storage_up/upper
	var/atom/movable/screen/storage/cell/cells
	var/atom/movable/screen/storage/corner/corner_top_left
	var/atom/movable/screen/storage/corner/top_right/corner_top_right
	var/atom/movable/screen/storage/corner/bottom_left/corner_bottom_left
	var/atom/movable/screen/storage/corner/bottom_right/corner_bottom_right
	var/atom/movable/screen/storage/rowjoin/rowjoin_left
	var/atom/movable/screen/storage/rowjoin/right/rowjoin_right
	var/atom/movable/screen/storage_hover/hovering

	/// Storage that owns us
	var/datum/storage/parent_storage
	/// HUD we were created for, needed to spawn hit cells later
	var/datum/hud/owner_hud

	/// One invisible hit-test atom per grid square (grid mode only).
	/// A single spanning atom only fires MouseEntered once, so we need one per square.
	var/list/atom/movable/screen/storage/hit_cell/hit_cells

	/// Last hover state, so we can skip redundant updates
	var/hover_item_ref
	var/hover_coordinates
	var/hover_w
	var/hover_h
	var/hover_valid
	var/hover_shown = FALSE
	/// world.time of the last hit cell enter / exit, used to tell "crossed into next square" from "left the grid"
	var/hover_entered_at = 0
	var/hover_exited_at = 0
	/// Pending timer that clears the hover if we really left the grid
	var/clear_timer

/datum/storage_interface/New(ui_style, datum/storage/parent_storage, mob/user)
	..()
	src.parent_storage = parent_storage
	owner_hud = user.hud_used
	closer = new(null, owner_hud, parent_storage)
	upper = new(null, owner_hud, parent_storage)
	cells = new(null, owner_hud, parent_storage)
	cells.owner_interface = src
	corner_top_left = new(null, owner_hud, parent_storage)
	corner_top_right = new(null, owner_hud, parent_storage)
	corner_bottom_left = new(null, owner_hud, parent_storage)
	corner_bottom_right = new(null, owner_hud, parent_storage)
	rowjoin_left = new(null, owner_hud, parent_storage)
	rowjoin_right = new(null, owner_hud, parent_storage)
	for (var/atom/movable/screen/ui_elem as anything in list_ui_elements(initializing = TRUE))
		ui_elem.icon = ui_style
	if(parent_storage.grid)
		hovering = new(null, owner_hud)
		// the hit cells own all mouse events in grid mode
		cells.mouse_opacity = MOUSE_OPACITY_TRANSPARENT

/// Returns all UI elements under this theme
/datum/storage_interface/proc/list_ui_elements(initializing = FALSE)
	. = list(cells, corner_top_left, corner_top_right, corner_bottom_left, corner_bottom_right, rowjoin_left, rowjoin_right, upper, closer)
	if(length(hit_cells))
		. += hit_cells

/datum/storage_interface/Destroy(force)
	if(clear_timer)
		deltimer(clear_timer)
		clear_timer = null
	QDEL_NULL(closer)
	QDEL_NULL(upper)
	QDEL_NULL(cells)
	QDEL_NULL(corner_top_left)
	QDEL_NULL(corner_top_right)
	QDEL_NULL(corner_bottom_left)
	QDEL_NULL(corner_bottom_right)
	QDEL_NULL(rowjoin_left)
	QDEL_NULL(rowjoin_right)
	QDEL_NULL(hovering)
	QDEL_LIST(hit_cells)
	parent_storage = null
	owner_hud = null
	return ..()

/// Hides the hover highlight without touching client.screen (just an alpha change)
/datum/storage_interface/proc/clear_hover(mob/user)
	if(!hover_shown)
		return
	hover_shown = FALSE
	hover_coordinates = null
	hover_item_ref = null
	if(hovering)
		hovering.alpha = 0

/// Called when the mouse leaves a hit cell. Entering the neighbouring square fires Enter right after Exit,
/// so we only clear if no Enter followed shortly after, i.e. the cursor actually left the grid.
/datum/storage_interface/proc/queue_clear(mob/user)
	hover_exited_at = world.time
	if(clear_timer || !hover_shown)
		return
	clear_timer = addtimer(CALLBACK(src, PROC_REF(finish_clear), user), 1, TIMER_STOPPABLE)

/datum/storage_interface/proc/finish_clear(mob/user)
	clear_timer = null
	if(hover_entered_at >= hover_exited_at)
		return // we moved into another square, keep the hover
	clear_hover(user)

/// Updates the hover highlight. `coordinates` is a precomputed grid coordinate from a hit cell,
/// so there is no params parsing here.
/datum/storage_interface/proc/update_hover(mob/user, coordinates)
	hover_entered_at = world.time
	if(!user?.client || !isliving(user) || !coordinates || !hovering)
		return
	var/obj/item/held_item = user.get_active_held_item()
	if(!held_item || !parent_storage.can_be_reached_by(user))
		clear_hover(user)
		return

	var/w = parent_storage.get_used_grid_size(held_item, TRUE)
	var/h = parent_storage.get_used_grid_size(held_item, FALSE)
	var/item_ref = REF(held_item)

	// Nothing changed since last time: do nothing at all
	if(hover_shown && item_ref == hover_item_ref && w == hover_w && h == hover_h && (coordinates ~= hover_coordinates))
		return

	var/size_changed = (w != hover_w || h != hover_h)
	hover_item_ref = item_ref
	hover_coordinates = coordinates

	var/valid = parent_storage.validate_grid_coordinates(coordinates, w, h, held_item)
	if(valid != hover_valid)
		hover_valid = valid
		hovering.color = valid ? COLOR_ASSEMBLY_GOLD : COLOR_RED_LIGHT

	if(size_changed)
		hover_w = w
		hover_h = h
		var/scale_x = w / world.icon_size
		var/scale_y = h / world.icon_size
		var/matrix/matrix = matrix().Scale(scale_x, scale_y)
		matrix.Translate(
			(world.icon_size / 2) * (scale_x - 1),
			(world.icon_size / 2) * (scale_y - 1),
		)
		hovering.transform = matrix //fuck byond tbh

	hovering.screen_loc = parent_storage.grid_coordinates_to_screen_loc(coordinates)
	hovering.alpha = initial(hovering.alpha) // 96

	// Only touch client.screen when it isn't already there
	if(!(user.client in hovering.users))
		hovering.users += user.client
		user.client.screen += hovering
	hover_shown = TRUE

/// Builds (when the size changes) and positions one hit cell per grid square
/datum/storage_interface/proc/update_hit_cells(
	screen_start_x,
	screen_pixel_x,
	screen_start_y,
	screen_pixel_y,
	columns,
	rows,
	mob/user_looking,
)
	if(!parent_storage.grid)
		return

	if(length(hit_cells) != columns * rows)
		if(user_looking.client && length(hit_cells))
			user_looking.client.screen -= hit_cells
		QDEL_LIST(hit_cells)
		hit_cells = list()
		for(var/i in 1 to columns * rows)
			var/atom/movable/screen/storage/hit_cell/hit = new(null, owner_hud, parent_storage)
			hit.owner_interface = src
			hit.icon = cells.icon
			hit_cells += hit
		if(user_looking.client)
			user_looking.client.screen += hit_cells

	var/index = 1
	for(var/y in 0 to rows - 1)
		for(var/x in 0 to columns - 1)
			var/atom/movable/screen/storage/hit_cell/hit = hit_cells[index++]
			hit.screen_loc = "[screen_start_x + x]:[screen_pixel_x],[screen_start_y + y]:[screen_pixel_y]"
			// Precompute once so the format always matches what validate_grid_coordinates / grid_coordinates_to_screen_loc expect
			hit.coordinates = parent_storage.screen_loc_to_grid_coordinates(hit.screen_loc)

	// squares moved or were rebuilt: drop the stale hover cache
	hover_coordinates = null
	hover_shown = FALSE
	if(hovering)
		hovering.alpha = 0

/// Updates position of all UI elements
/datum/storage_interface/proc/update_position(
	screen_start_x,
	screen_pixel_x,
	screen_start_y,
	screen_pixel_y,
	columns,
	rows,
	mob/user_looking,
	atom/real_location,
	list/datum/numbered_display/numbered_contents,
)
	var/number_of_hands = user_looking.get_num_hand_slots()
	while(number_of_hands > user_looking.default_hand_amount)
		number_of_hands /= user_looking.default_hand_amount
		screen_start_y++
	var/start_pixel_x = screen_start_x * 32 + screen_pixel_x
	var/start_pixel_y = screen_start_y * 32 + screen_pixel_y
	var/end_pixel_x = start_pixel_x + (columns - 1) * 32
	var/end_pixel_y = start_pixel_y + (rows - 1) * 32

	cells.screen_loc = spanning_screen_loc(start_pixel_x, start_pixel_y, end_pixel_x, end_pixel_y)
	var/left_edge_loc = spanning_screen_loc(min(start_pixel_x + 32, end_pixel_x), start_pixel_y, end_pixel_x, end_pixel_y)
	var/right_edge_loc = spanning_screen_loc(start_pixel_x, start_pixel_y, max(start_pixel_x, end_pixel_x - 32), end_pixel_y)
	corner_top_left.screen_loc = left_edge_loc
	corner_bottom_left.screen_loc = left_edge_loc
	corner_top_right.screen_loc = right_edge_loc
	corner_bottom_right.screen_loc = right_edge_loc

	var/row_left_loc = spanning_screen_loc(start_pixel_x, start_pixel_y + 27, start_pixel_x, start_pixel_y + 27 + max(0, rows - 2) * 32)
	rowjoin_left.screen_loc = row_left_loc
	rowjoin_left.alpha = (rows > 1) * 255

	var/row_right_loc = spanning_screen_loc(end_pixel_x, start_pixel_y + 27, end_pixel_x, start_pixel_y + 27 + max(0, rows - 2) * 32)
	rowjoin_right.screen_loc = row_right_loc
	rowjoin_right.alpha = (rows > 1) * 255

	upper.screen_loc = "[screen_start_x + columns]:[screen_pixel_x + 8],[screen_start_y]:[screen_pixel_y]"
	upper.invisibility = parent_storage.parent.loc?.atom_storage ? 0 : INVISIBILITY_MAXIMUM

	closer.screen_loc = "[screen_start_x + columns]:[screen_pixel_x - 5],[screen_start_y]:[screen_pixel_y]"

	update_hit_cells(screen_start_x, screen_pixel_x, screen_start_y, screen_pixel_y, columns, rows, user_looking)

	add_items(arglist(args))

/datum/storage_interface/proc/add_items(
	screen_start_x,
	screen_pixel_x,
	screen_start_y,
	screen_pixel_y,
	columns,
	rows,
	mob/user_looking,
	atom/real_location,
	list/datum/numbered_display/numbered_contents,
)
	if(parent_storage.grid)
		add_items_grid(screen_start_x, screen_pixel_x, screen_start_y, screen_pixel_y, real_location)
		return

	var/current_x = screen_start_x
	var/current_y = screen_start_y
	var/turf/our_turf = get_turf(real_location)

	var/list/obj/storage_contents = list()
	if (islist(numbered_contents))
		for(var/content_type in numbered_contents)
			var/datum/numbered_display/numberdisplay = numbered_contents[content_type]
			storage_contents[numberdisplay.sample_object] = MAPTEXT("<font color='white'>[(numberdisplay.number > 1)? "[numberdisplay.number]" : ""]</font>")
	else
		for(var/obj/item as anything in real_location)
			storage_contents[item] = ""

	for(var/obj/item as anything in storage_contents)
		item.mouse_opacity = MOUSE_OPACITY_OPAQUE
		item.screen_loc = "[current_x]:[screen_pixel_x + item.base_pixel_x],[current_y]:[screen_pixel_y + item.base_pixel_y]"
		if(parent_storage.numerical_stacking)
			item.maptext = storage_contents[item]
		SET_PLANE(item, ABOVE_HUD_PLANE, our_turf)
		current_x++
		if(current_x - screen_start_x < columns)
			continue
		current_x = screen_start_x

		current_y++
		if(current_y - screen_start_y >= rows)
			break

/datum/storage_interface/proc/add_items_grid(screen_start_x, screen_pixel_x, screen_start_y, screen_pixel_y, atom/real_location)
	var/turf/our_turf = get_turf(real_location)

	for(var/obj/item/thing as anything in real_location)
		if(QDELETED(thing))
			continue

		var/anchor = parent_storage.item_to_grid_anchor(thing)
		if(!anchor)
			continue // shouldn't happen once grid_add_item is called on insert, but don't render orphans

		// The hit cells sit above the items and forward clicks, so items must not compete for mouse events
		thing.mouse_opacity = MOUSE_OPACITY_TRANSPARENT

		var/mutable_appearance/bound_underlay = parent_storage.get_bound_underlay(thing)
		thing.underlays = list(bound_underlay)

		thing.screen_loc = parent_storage.grid_coordinates_to_screen_loc(anchor, thing)
		SET_PLANE(thing, SPLASHSCREEN_PLANE, our_turf)

		if(parent_storage.numerical_stacking)
			thing.maptext = "" // grid mode doesn't stack visually; each item occupies its own footprint

///Silicon subtype of storage interface used by their model storage.
/datum/storage_interface/silicon
	var/obj/item/robot_model/robot_model

/datum/storage_interface/silicon/New(ui_style, datum/storage/parent_storage, mob/user)
	. = ..()
	robot_model = parent_storage.real_location

/datum/storage_interface/silicon/add_items(
	screen_start_x,
	screen_pixel_x,
	screen_start_y,
	screen_pixel_y,
	columns,
	rows,
	mob/user_looking,
	atom/real_location,
	list/datum/numbered_display/numbered_contents,
)
	var/list/usable_modules = robot_model.get_usable_modules()

	var/current_x = screen_start_x
	var/current_y = screen_start_y
	var/turf/our_turf = get_turf(real_location)

	for(var/obj/item/item in usable_modules)
		//Only for non active modules
		if(item.item_flags & IN_STORAGE)
			item.mouse_opacity = MOUSE_OPACITY_OPAQUE
			SET_PLANE(item, ABOVE_HUD_PLANE, our_turf)
			item.screen_loc = "[current_x]:[screen_pixel_x + item.base_pixel_x],[current_y]:[screen_pixel_y + item.base_pixel_y]"

		current_x++
		if(current_x - screen_start_x < columns)
			continue
		current_x = screen_start_x

		current_y++
		if(current_y - screen_start_y >= rows)
			break
