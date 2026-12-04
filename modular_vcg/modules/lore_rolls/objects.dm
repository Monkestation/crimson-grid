/obj/proc/attach_lore(datum/lore_datum/incoming_data)
	var/datum/lore_datum/incoming_datum = new incoming_data.type()
	AddElement(/datum/element/examine_lore, lore_hint = incoming_datum.lore_info, lore = incoming_datum.lore_text, lore_extra = incoming_datum.lore_detail, lore_extra_fail = incoming_datum.lore_detail_false, lore_skills = incoming_datum.skill_list, lore_diff = incoming_datum.roll_difficulty)

/obj/item/plate/tester_1
	name = "Load-Bearing Lore Plate"

/obj/item/plate/tester_1/Initialize(mapload)
	. = ..()
	var/datum/lore_datum/tester_datum_1/datum_to_enter = new()
	attach_lore(datum_to_enter)

/obj/item/plate/tester_2
	name = "Load-Bearing Lore Plate 2.0"

/obj/item/plate/tester_2/Initialize(mapload)
	. = ..()
	var/datum/lore_datum/tester_datum_2/datum_to_enter = new()
	attach_lore(datum_to_enter)
