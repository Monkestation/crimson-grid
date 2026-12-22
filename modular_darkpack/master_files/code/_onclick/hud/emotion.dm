/atom/movable/screen/mood/Initialize(mapload, datum/hud/hud_owner)
	. = ..()
	register_context()

/atom/movable/screen/mood/add_context(atom/source, list/context, obj/item/held_item, mob/user)
	. = ..()
	context[SCREENTIP_CONTEXT_LMB] = "See Moodlets"
	context[SCREENTIP_CONTEXT_RMB] = "Set Emotion"
	return CONTEXTUAL_SCREENTIP_SET

/atom/movable/screen/mood/Click(location, control, params)
	var/list/modifiers = params2list(params)
	if(LAZYACCESS(modifiers, RIGHT_CLICK))
		if(hud.mymob?.change_emotions())
			return
	return ..()
