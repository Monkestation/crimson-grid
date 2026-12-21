/datum/lazy_template/airplane
	key = LAZY_TEMPLATE_KEY_AIRPLANE
	map_name = "airplane"

/datum/lazy_template/airplane/lazy_load()
	. = ..()
	var/datum/turf_reservation/reservation = .
	if(!reservation)
		return
	// the outside is one picture cut into tiles, named after where they sit in the map
	for(var/deck in 1 to length(reservation.bottom_left_turfs))
		var/turf/corner = reservation.bottom_left_turfs[deck]
		for(var/turf/open/airplane_sky/skin/tile in block(corner, reservation.top_right_turfs[deck]))
			tile.paint("[deck]_[tile.x - corner.x]_[tile.y - corner.y]")
	if(!GLOB.airplane_flight)
		GLOB.airplane_flight = new

/datum/lazy_template/airport_terminal
	key = LAZY_TEMPLATE_KEY_AIRPORT_TERMINAL
	map_name = "airport_terminal"
