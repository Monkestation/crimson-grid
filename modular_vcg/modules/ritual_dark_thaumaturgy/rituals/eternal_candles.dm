/obj/ritual_rune/dark/eternal_candles
	name = "burn at his will"
	desc = "Absorbing the life force from the heart of the living, fullfil your candles with soul and make them eternal"
	icon_state = "rune7"
	word = "IN'FERN'ALO'LA'FIRO'LIS"
	cost = 1
	level = 3
	sacrifices = list(/obj/item/organ/heart)

/obj/ritual_rune/dark/eternal_candles/complete()
	. = ..()
	var/turf/our_turf = get_turf(src)
	var/our_candles_on_turf = list()
	our_candles_on_turf = our_turf.get_all_contents_type(/obj/item/flashlight/flare/candle)

	for(var/initial_candle in our_candles_on_turf)
		if(!istype(initial_candle,/obj/item/flashlight/flare/candle/infinite))
			qdel(initial_candle)
		new /obj/item/flashlight/flare/candle/infinite(get_turf(src))
