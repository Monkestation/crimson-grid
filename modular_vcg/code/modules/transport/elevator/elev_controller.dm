/obj/machinery/button/elevator/attack_hand_secondary(mob/user, list/modifiers)
	if(device?.activate(user, DOWN))
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
	return ..()
