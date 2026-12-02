/obj/item/bodypart/on_removal(mob/living/carbon/old_owner)
	. = ..()

	var/obj/item/bodypart/removed_bodypart = src
	if(removed_bodypart.bodypart_flags & BODYPART_INFERNAL_IMMORTALITY)
		ADD_TRAIT(src, TRAIT_HAUNTED, BODYPART_INFERNAL_IMMORTALITY) // fuck i am not sure what to place at the source arg, like bitflag? or smth another

