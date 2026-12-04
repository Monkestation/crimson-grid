/datum/lore_datum
	var/name = "Generic Lore Datum"
	var/roll_difficulty = 5 //Diffiulty of the lore roll
	var/list/skill_list = list() // Stat/skill combo to roll for goes here
	var/lore_info = "Look again for more information..." //Sets the lore hint text, what shows under the regular description prompting the player to look again.
	var/lore_text = "Universal lore text." //This displays for anyone looking at the item and is the "generic" information that should be avaialbe to anyone without the need for a roll
	var/lore_detail = "Detailed lore text." // Displayed as an addition to the above, when a skill check is passed
	var/lore_detail_false = "False lore text." //Displayed when test is failed or botched

/datum/lore_datum/tester_datum_1
	name = "Tester Lore 1"
	roll_difficulty = 1
	skill_list = list(STAT_INTELLIGENCE,STAT_ACADEMICS)
	lore_info = "<br>This test should succeed if I look at the plate again."
	lore_text = "<p>This is the general description. This gets sent no matter what.</p>"
	lore_detail = "<p>As expected, success. Not this message should appear for me no matter what for the rest of the round.</p>"
	lore_detail_false = "<p>I am very good at rolling. This message will now repeat without a roll ntil the round is over.</p>"

/datum/lore_datum/tester_datum_2
	name = "Tester Lore 2"
	roll_difficulty = 10
	skill_list = list(STAT_STRENGTH,STAT_ATHLETICS)
	lore_info = "<br>This test should fail if I look at the plate again."
	lore_text = "<p>This is the general description for the other plate. This gets sent no matter what.</p>"
	lore_detail = "<p>I am very good at rolling. This message will now repeat without a roll ntil the round is over.</p>"
	lore_detail_false = "<p>As expected, failure. Not this message should appear for me no matter what for the rest of the round.</p>"
