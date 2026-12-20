
/obj/item/bodypart/get_butcher_drops()
	. = ..()
	if(!islist(.))
		return
	.[/obj/item/stack/sheet/sinew] += 1
