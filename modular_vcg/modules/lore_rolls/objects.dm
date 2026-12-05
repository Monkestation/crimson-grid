/obj/proc/attach_lore(datum/lore_datum/incoming_data)
	var/datum/lore_datum/incoming_datum = new incoming_data.type()
	AddElement(/datum/element/examine_lore, lore_hint = incoming_datum.lore_info, lore = incoming_datum.lore_text, lore_extra = incoming_datum.lore_detail, lore_extra_fail = incoming_datum.lore_detail_false, lore_skills = incoming_datum.skill_list, lore_diff = incoming_datum.roll_difficulty)
