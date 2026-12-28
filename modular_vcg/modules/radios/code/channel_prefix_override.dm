// If set on a radio, replaces the channel prefix on this radio's messages with the specified text. Colour/formatting is unaffected.
// This is intended for use with ERT radios, so SWAT radios still speak on the police network but show [SWAT] instead of [Police] for the prefix.

/obj/item/radio
	var/channel_prefix_override

// Applied when broadcast is made, since frequency_name is overwritten during signal processing.

/datum/signal/subspace/vocal/broadcast()
	var/obj/item/radio/source_radio = source
	if(istype(source_radio) && source_radio.channel_prefix_override)
		data["frequency_name"] = source_radio.channel_prefix_override
	return ..()
