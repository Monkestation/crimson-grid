/obj/item/radio/headset/darkpack/nps_rangers
	name = "\improper Ranger radio"
	icon_state = "pp25"
	radio_network = NETWORK_NPS_RANGERS

/obj/item/radio/headset/darkpack/nps_rangers/Initialize(mapload)
	. = ..()
	set_frequency(FREQ_NPS_RANGERS)
	radio_id = rand(1, 999) // Doesn't have a transceiver, and random ID makes sure it can't get linked to a different one. IDs can theoretically clash, but this won't break anything and is very unlikely in the first place, so fixing that probably isn't worth it.

/obj/item/radio/headset/darkpack/nps_rangers/examine(mob/user)
	. = ..()
	var/turf/current_turf = get_turf(src)
	. += span_info("GPS Location: " + english_list(list(current_turf.x, current_turf.y, current_turf.z), and_text = ", "))

/obj/machinery/telecomms/allinone/public/Initialize(mapload)
	. = ..()
	freq_listening |= FREQ_NPS_RANGERS
	frequency_infos["[FREQ_NPS_RANGERS]"] = list(
		"name" = RADIO_CHANNEL_NPS_RANGERS,
		"color" = RADIO_COLOR_NPS_RANGERS
	)
