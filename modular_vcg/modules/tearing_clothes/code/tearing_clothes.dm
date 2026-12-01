// // CRIMSON EDIT ADD: You can tear clothes to get sheets
// /obj/item/clothing/suit
// 	/// The number of sheets dropped by this suit OR CLOTHING when cut, its 3 by default for bedsheet, but lets it be 1 for suits
// 	var/stack_amount = 1
// 	/// Cutting it up will yield this.
// 	var/stack_type = /obj/item/stack/sheet/cloth

// All that code stolen from /obj/item/bedsheet/item_interaction(...)
/obj/item/clothing/item_interaction(mob/living/user, obj/item/weapon, list/modifiers)
	. = NONE
	if(!istype(weapon, repairable_by))
		if(weapon.tool_behaviour != TOOL_WIRECUTTER && !weapon.get_sharpness())
			return NONE
		user.balloon_alert(user, "tearing up...")
		user.playsound_local(get_turf(user), 'sound/effects/cloth_rip.ogg', 20, TRUE)
		if(!do_after(user, 3 SECONDS))
			return ITEM_INTERACT_BLOCKING

		var/obj/item/stack/shreds = new stack_type(get_turf(src), stack_amount)
		if(!QDELETED(shreds)) // Stacks merged
		transfer_fingerprints_to(shreds)
		shreds.add_fingerprint(user)
		to_chat(user, span_notice("You tear [src] up."))
		qdel(src)
		return ITEM_INTERACT_SUCCESS

	switch(damaged_clothes)
		if(CLOTHING_PRISTINE)
			return

		if(CLOTHING_DAMAGED)
			var/obj/item/stack/cloth_repair = weapon
			cloth_repair.use(1)
			repair(user)
			return ITEM_INTERACT_SUCCESS

		if(CLOTHING_SHREDDED)
			var/obj/item/stack/cloth_repair = weapon
			if(cloth_repair.amount < 3)
				to_chat(user, span_warning("You require 3 [cloth_repair.name] to repair [src]."))
				return ITEM_INTERACT_BLOCKING
			to_chat(user, span_notice("You begin fixing the damage to [src] with [cloth_repair]..."))
			if(!do_after(user, 6 SECONDS, src) || !cloth_repair.use(3))
				return ITEM_INTERACT_BLOCKING
			repair(user)
			return ITEM_INTERACT_SUCCESS
