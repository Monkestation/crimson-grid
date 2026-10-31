/mob/living/carbon/human/update_visible_name()
	. = ..()
	replay_record_mob_name(src)
