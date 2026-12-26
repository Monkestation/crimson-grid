/obj/item/mcobject/messaging/signal_receiver
	name = "signal receiver component"

	icon = 'modular_vcg/icons/obj/mechcomp/mechcomp.dmi'
	icon_state = "comp_signal"
	base_icon_state = "comp_signal"

	var/datum/radio_frequency/radio_connection
	var/signal_frequency = FREQ_SIGNALER
	var/code = DEFAULT_SIGNALER_CODE

/obj/item/mcobject/messaging/signal_receiver/Initialize(mapload)
	. = ..()
	MC_ADD_CONFIG("Change Signal Frequency", adjust_frequency)
	MC_ADD_CONFIG("Change Signal Code", adjust_code)
	MC_ADD_INPUT("Input Signal Frequency", input_frequency)
	MC_ADD_INPUT("Input Signal Code", input_code)

	set_frequency(signal_frequency)

/obj/item/mcobject/messaging/signal_receiver/Destroy(force)
	SSradio.remove_object(src, signal_frequency)
	radio_connection = null
	return ..()

/obj/item/mcobject/messaging/signal_receiver/examine(mob/user)
	. = ..()
	. += span_info("Frequency: [signal_frequency / 10], Code: [code]")

/obj/item/mcobject/messaging/signal_receiver/proc/set_frequency(new_frequency)
	SSradio.remove_object(src, signal_frequency)
	signal_frequency = sanitize_frequency(new_frequency, TRUE)
	radio_connection = SSradio.add_object(src, signal_frequency, RADIO_SIGNALER)

/obj/item/mcobject/messaging/signal_receiver/proc/adjust_frequency(mob/user, obj/item/tool, override_freq)
	var/new_freq = override_freq || tgui_input_number(user, "Change the Signal Frequency", name, signal_frequency / 10, max_value = MAX_FREE_FREQ / 10, min_value = MIN_FREE_FREQ / 10, round_value = FALSE)
	if(!new_freq)
		return
	new_freq = round(new_freq, 0.1)
	set_frequency(unformat_frequency(new_freq))
	balloon_alert(user, "signal frequency changed to [signal_frequency / 10]")
	return TRUE

/obj/item/mcobject/messaging/signal_receiver/proc/adjust_code(mob/user, obj/item/tool, override_code)
	var/new_code = override_code || tgui_input_number(user, "Change the Signal Code", name, code, max_value = 100, min_value = 1)
	if(!new_code)
		return
	code = new_code
	balloon_alert(user, "signal code changed to [code]")
	return TRUE

/obj/item/mcobject/messaging/signal_receiver/proc/input_frequency(datum/mcmessage/input)
	var/buffer = text2num(input.cmd)
	if(!IS_SAFE_NUM(buffer))
		return
	return adjust_frequency(null, null, buffer)

/obj/item/mcobject/messaging/signal_receiver/proc/input_code(datum/mcmessage/input)
	var/buffer = text2num(input.cmd)
	if(!IS_SAFE_NUM(buffer))
		return
	return adjust_code(null, null, buffer)

/obj/item/mcobject/messaging/signal_receiver/receive_signal(datum/signal/signal)
	if(!anchored || !signal || signal.data["code"] != code)
		return
	if(!fire(stored_message)) // to prevent duplicate flash() calls
		flash()
