
/obj/machinery/elevator_control_panel/ui_data(mob/user)
	. = ..()
	var/datum/transport_controller/linear/elevator/lift = lift_weakref?.resolve()
	if(!istype(lift))
		return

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
