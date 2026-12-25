/datum/lazy_template/airplane
	key = LAZY_TEMPLATE_KEY_AIRPLANE
	map_name = "airplane"

/datum/lazy_template/airplane/lazy_load()
	. = ..()
	var/datum/turf_reservation/reservation = .
	if(!reservation)
		return
	// the outside is one picture cut into tiles, named after where they sit in the map
	var/list/seats = list()
	for(var/deck in 1 to length(reservation.bottom_left_turfs))
		var/turf/corner = reservation.bottom_left_turfs[deck]
		for(var/turf/tile as anything in block(corner, reservation.top_right_turfs[deck]))
			if(istype(tile, /turf/open/airplane_sky/skin))
				var/turf/open/airplane_sky/skin/skin = tile
				skin.paint("[deck]_[tile.x - corner.x]_[tile.y - corner.y]")
				continue
			var/obj/structure/chair/comfy/shuttle/airplane/seat = locate() in tile
			if(seat)
				seats += seat
	// a different handful of passengers brought their pets on board every flight
	for(var/i in 1 to min(10, length(seats)))
		var/obj/structure/chair/comfy/shuttle/airplane/seat = pick_n_take(seats)
		new /obj/item/pet_carrier/airplane(seat.loc)
	if(!GLOB.airplane_flight)
		GLOB.airplane_flight = new
