// // CRIMSON EDIT ADD: You can tear clothes to get sheets
// /obj/item/clothing/suit
// 	/// The number of sheets dropped by this suit OR CLOTHING when cut, its 3 by default for bedsheet, but lets it be 1 for suits
// 	var/stack_amount = 1
// 	/// Cutting it up will yield this.
// 	var/stack_type = /obj/item/stack/sheet/cloth

// // All that code stolen from /obj/item/bedsheet/item_interaction(...)
// /obj/item/clothing/suit/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
// 	. = ..()

// 	// Checking, if we can like, sharp or some kinda like knife item, its stolen from bedsheets code
// 	if(tool.tool_behaviour != TOOL_WIRECUTTER && !tool.get_sharpness())
// 		return NONE

// 	var/obj/item/stack/shreds = new stack_type(get_turf(src), stack_amount)
// 	if(!QDELETED(shreds)) // Stacks merged
// 		transfer_fingerprints_to(shreds)
// 		shreds.add_fingerprint(user)
// 	to_chat(user, span_notice("You tear [src] up."))
// 	qdel(src)
// 	return ITEM_INTERACT_SUCCESS
