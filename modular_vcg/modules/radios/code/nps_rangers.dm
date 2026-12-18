/obj/item/radio/headset/darkpack/nps_rangers
	name = "\improper P25 radio"
	icon_state = "pp25"
	radio_network = NETWORK_NPS_RANGERS

/obj/item/radio/headset/darkpack/nps_rangers/Initialize(mapload)
	. = ..()
	set_frequency(FREQ_NPS_RANGERS)
	radio_id = rand(1, 999) // Doesn't have a transceiver, and random ID makes sure it can't get linked to a different one. IDs can theoretically clash, but this won't break anything and is very unlikely in the first place, so fixing that probably isn't worth it.

/obj/machinery/telecomms/allinone/public/Initialize(mapload)
	. = ..()
	freq_listening |= FREQ_NPS_RANGERS
	frequency_infos["[FREQ_NPS_RANGERS]"] = list(
		"name" = RADIO_CHANNEL_NPS_RANGERS,
		"color" = RADIO_COLOR_NPS_RANGERS
	)

/obj/machinery/telecomms/allinone/police/Initialize(mapload) // this is for maps that use seperate radio allinone setups instead of one combined, connects ranger radios to the cop radio setup.
	. = ..()
	freq_listening |= FREQ_NPS_RANGERS
	frequency_infos["[FREQ_NPS_RANGERS]"] = list(
		"name" = RADIO_CHANNEL_NPS_RANGERS,
		"color" = RADIO_COLOR_NPS_RANGERS
	)
