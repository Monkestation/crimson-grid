/datum/lazy_template/airplane
	key = LAZY_TEMPLATE_KEY_AIRPLANE
	map_name = "airplane"

/datum/lazy_template/airplane/lazy_load()
	. = ..()
	if(. && !GLOB.airplane_flight)
		GLOB.airplane_flight = new

/datum/lazy_template/airport_terminal
	key = LAZY_TEMPLATE_KEY_AIRPORT_TERMINAL
	map_name = "airport_terminal"
