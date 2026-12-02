/obj/item/bodypart/on_removal(mob/living/carbon/old_owner)
	. = ..()

	var/obj/item/bodypart/removed_bodypart = src
	if(removed_bodypart.bodypart_flags & BODYPART_INFERNAL_IMMORTALITY)
		// ADD_TRAIT(removed_bodypart, TRAIT_HAUNTED, INFERNAL_IMMORTALITY_TRAIT_SOURCE) // fuck i am not sure what to place at the source arg, like bitflag? or smth another
		removed_bodypart.AddComponent(/datum/component/haunted_item, haunt_color = "#00ed43")
