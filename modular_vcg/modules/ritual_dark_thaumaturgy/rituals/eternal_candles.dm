/obj/ritual_rune/dark/eternal_candles
	name = "eternal candles"
	desc = "makes your candles eternal"
	icon_state = "rune7"
	word = "FE'LIS"
	cost = 1
	level = 3
	sacrifices = list(/obj/item/flashlight/flare/candle)

/obj/ritual_rune/dark/eternal_candles/complete()
	. = ..()
	var/our_turf = src.get_turf()
	var/our_candles_on_turf = list()
	our_candles_on_turf = our_turf.get_all_contents_type(/obj/item/flashlight/flare/candle)

	for(var/initial_candle in our_candles_on_turf)
		qdel(initial_candle)
		new /obj/item/flashlight/flare/candle/infinite
