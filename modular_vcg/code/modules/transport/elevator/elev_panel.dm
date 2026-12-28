
/obj/machinery/elevator_control_panel/ui_data(mob/user)
	. = ..()
	var/datum/transport_controller/linear/elevator/lift = lift_weakref?.resolve()
	if(istype(lift))
		// Easiest way to hijack current TGUI code
		switch(lift.current_elevator_direction)
			if(UP)
				.["currently_moving_to_floor"] = SHORT_REAL_LIMIT
			if(DOWN)
				.["currently_moving_to_floor"] = -SHORT_REAL_LIMIT
			else
				.["currently_moving_to_floor"] = .["current_floor"]

		.["all_queued_floors"] = list()
		for(var/z_level_text in lift.floor_queue)
			.["all_queued_floors"] += text2num(z_level_text)

/obj/machinery/elevator_control_panel/ui_act(action, list/params, datum/tgui/ui, datum/ui_state/state)
	if(!check_panel())
		return TRUE // We shouldn't be usable right now, update UI

	var/datum/transport_controller/linear/elevator/lift = lift_weakref?.resolve()
	if(!istype(lift))
		return ..()

	switch(action)
		if("move_lift")
			if(!allowed(usr))
				balloon_alert(usr, "access denied!")
				return

			var/desired_z = params["z"]
			// num2text here is required as the z is stored as strings in the list, but passed here as a number.
			if(!(num2text(desired_z) in linked_elevator_destination))
				return TRUE // Something is inaccurate, update UI

			INVOKE_ASYNC(lift, TYPE_PROC_REF(/datum/transport_controller/linear/elevator, add_to_queue), desired_z, CALLBACK(src, PROC_REF(check_panel)), usr)
			last_move_target = desired_z
			return TRUE // Succcessfully initiated a move. Regardless of whether it actually works, update the UI

		if("door_open")
			lift.hold_doors_open(CALLBACK(src, PROC_REF(check_panel)), usr)
			return

	return ..()
