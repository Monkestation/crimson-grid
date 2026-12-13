/proc/is_police(mob/user)
	return (/datum/job_department/police in user.mind?.assigned_role?.departments_list)

/proc/refuse_police_customer(mob/user, mob/living/carbon/human/npc/dealer)
	if(!is_police(user))
		return FALSE
	if(dealer)
		dealer.realistic_say("I don't deal with cops.")
	else
		to_chat(user, span_warning("Nobody here will deal with a cop."))
	return TRUE

/obj/structure/retail
	var/refuses_police = FALSE

/obj/structure/retail/black_market
	refuses_police = TRUE

/obj/structure/retail/triad
	refuses_police = TRUE

/obj/structure/retail/attack_hand(mob/user, list/modifiers)
	if(refuses_police && refuse_police_customer(user, my_owner))
		return TRUE
	return ..()

/obj/lombard/blackmarket/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	if(refuse_police_customer(user, owner))
		return ITEM_INTERACT_BLOCKING
	return ..()

/obj/lombard/blackmarket/mouse_drop_receive(atom/sold, mob/living/user, params)
	if(refuse_police_customer(user, owner))
		return
	return ..()
