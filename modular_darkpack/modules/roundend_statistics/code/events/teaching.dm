/datum/roundend_event/teaching
	category = ROUNDEND_CATEGORY_DISCIPLINES
	max_shown = 1
	/// the kindred who taught the discipline
	var/teacher
	/// the kindred who learned the discipline
	var/student
	/// the discipline taught
	var/discipline

/datum/roundend_event/teaching/New(mob/living/teacher, mob/living/student, discipline)
	. = ..()
	src.teacher = roundend_character(teacher)
	src.student = roundend_character(student)
	src.discipline = discipline

/datum/roundend_event/teaching/get_text()
	return "[teacher] passed the secrets of [discipline] to [student], as the Blood of Caine taught its old lessons once more."

/datum/roundend_event/teaching/get_overflow_text(count)
	return "[count] Disciplines passed from Kindred to Kindred tonight, among them:"
