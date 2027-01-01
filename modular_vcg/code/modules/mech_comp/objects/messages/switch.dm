/obj/item/mcobject/messaging/switch
	name = "switch component"
	desc = "A switch component that allows input messages to pass through as output when toggled on."
	base_icon_state = "comp_toggle"
	icon_state = "comp_toggle"

	/// Whether messages can pass through or not
	var/on = TRUE

/obj/item/mcobject/messaging/switch/Initialize(mapload)
	. = ..()
	configs -= MC_CFG_OUTPUT_MESSAGE
	MC_ADD_INPUT("Input Source", upon_input_received)
	MC_ADD_INPUT("Toggle State", toggle_state)
	MC_ADD_INPUT("Switch On", activate)
	MC_ADD_INPUT("Switch Off", deactivate)

/obj/item/mcobject/messaging/switch/examine(mob/user)
	. = ..()
	. += span_info("Currently [on ? "ON and allowing inputs through." : "OFF and blocking inputs."]")

/obj/item/mcobject/messaging/switch/proc/toggle_state(datum/mcmessage/input)
	on = !on
	return TRUE

/obj/item/mcobject/messaging/switch/proc/activate(datum/mcmessage/input)
	on = TRUE
	return TRUE

/obj/item/mcobject/messaging/switch/proc/deactivate(datum/mcmessage/input)
	on = FALSE
	return TRUE

/obj/item/mcobject/messaging/switch/proc/upon_input_received(datum/mcmessage/input)
	if(!on)
		return
	fire(input)
