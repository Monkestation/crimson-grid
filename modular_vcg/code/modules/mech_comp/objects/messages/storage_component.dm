/obj/item/mcobject/messaging/storage
	name = "storage component"
	desc = "A storage device that can only be deposited into and withdrawn from by other components."

	icon = 'modular_vcg/icons/obj/mechcomp/mechcomp.dmi'
	icon_state = "comp_storage"
	base_icon_state = "comp_storage"

	var/total_weight = 0
	var/total_items = 0

	///does this send the amount of items or total weight as its signal?
	var/outputs_items = FALSE

/obj/item/mcobject/messaging/storage/Initialize(mapload)
	. = ..()

	MC_ADD_INPUT("Send Signal", send_signal)
	MC_ADD_CONFIG("Swap Output Signal", swap_signal)

	create_storage(storage_type = /datum/storage/storage_component)

/obj/item/mcobject/messaging/storage/set_anchored(anchorvalue)
	. = ..()
	if(!.)
		return
	if(!anchored)
		atom_storage.remove_all(drop_location(), FALSE)

/obj/item/mcobject/messaging/storage/multitool_act_secondary(mob/living/user, obj/item/tool)
	if(multitool_set_comp_buffer(tool, src))
		to_chat(user, span_notice("You save the data in the [tool.name]'s buffer."))
	return TRUE

/obj/item/mcobject/messaging/storage/proc/swap_signal(mob/user, obj/item/tool)
	outputs_items = !outputs_items
	say("SUCCESS: Will now output [outputs_items ? "Item Count" : "Total Weight"]")
	return TRUE

/obj/item/mcobject/messaging/storage/proc/send_signal(datum/mcmessage/input)
	fire(outputs_items ? total_items : total_weight)

/obj/item/mcobject/messaging/storage/proc/attempt_insert(obj/item/inserter, obj/item/mcobject/component)
	if(atom_storage.attempt_insert(to_insert = inserter, override = TRUE, messages = FALSE, force = STORAGE_SOFT_LOCKED))
		total_weight += inserter.w_class
		total_items++
		say("[inserter.name] received from [component.name]")
		return TRUE
