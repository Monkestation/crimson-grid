/datum/lore_datum
	var/name = "Generic Lore Datum"
	var/roll_difficulty = 5 //Diffiulty of the lore roll
	var/list/skill_list = list() // Stat/skill combo to roll for goes here
	var/lore_info = "Look again for more information..." //Sets the lore hint text, what shows under the regular description prompting the player to look again.
	var/lore_text = "Universal lore text." //This displays for anyone looking at the item and is the "generic" information that should be avaialbe to anyone without the need for a roll
	var/lore_detail = "Detailed lore text." // Displayed as an addition to the above, when a skill check is passed
	var/lore_detail_false = "False lore text." //Displayed when test is failed or botched

/obj/proc/attach_lore(datum/lore_datum/attached_datum)
	AddElement(/datum/element/examine_lore, lore_data = attached_datum)
