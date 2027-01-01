/mob/living/carbon/human
	/// [ref] = last examine time
	var/alist/last_examined_by = alist()

/mob/living/carbon/human/update_visible_name()
	. = ..()
	replay_record_mob_name(src)

/mob/living/carbon/human/examine(mob/user)
	. = ..()
	if(ishuman(user) && !(HAS_TRAIT(src, TRAIT_UNKNOWN_APPEARANCE) || HAS_TRAIT(user, TRAIT_CANNOT_FOCUS)))
		last_examined_by[REF(user)] = world.time
