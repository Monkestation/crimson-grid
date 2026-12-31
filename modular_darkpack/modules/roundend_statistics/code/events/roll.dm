/// a single dice roll, the best or worst of the round
/datum/roundend_event/roll
	category = ROUNDEND_CATEGORY_DICE
	abstract_type = /datum/roundend_event/roll
	/// whoever rolled
	var/roller
	/// bumper text of the roll
	var/bumper
	/// successes scored, negative if its a botch
	var/successes
	/// dice rolled, not counting automatic successes
	var/dice
	/// bonus dice added, negative if its penalty dice
	var/bonus
	/// automatic successes added
	var/auto_successes
	/// difficulty of the roll
	var/difficulty
	/// dice that landed on 10
	var/tens = 0
	/// dice that landed on 1
	var/botches = 0

/datum/roundend_event/roll/New(mob/living/roller, bumper, successes, bonus, auto_successes, difficulty, list/rolled_dice)
	. = ..()
	src.roller = roundend_character(roller)
	src.bumper = bumper
	src.successes = successes
	src.dice = length(rolled_dice) - auto_successes
	src.bonus = bonus
	src.auto_successes = auto_successes
	src.difficulty = difficulty
	for(var/face in rolled_dice)
		if(face == 10)
			tens++
		else if(face == 1)
			botches++

/datum/roundend_event/roll/get_text()
	var/list/details = list()
	if(bonus)
		details += "[abs(bonus)] [bonus > 0 ? "bonus" : "penalty"] di[abs(bonus) == 1 ? "e" : "ce"]"
	if(auto_successes)
		details += "[auto_successes] automatic success[auto_successes == 1 ? "" : "es"]"
	details += "[tens] ten\s"
	details += "[botches] botch[botches == 1 ? "" : "es"]"
	return "[roller] scored [successes] success[abs(successes) == 1 ? "" : "es"] on [bumper != "roll" ? "\a [LOWER_TEXT(bumper)] roll of " : ""][dice] di[dice == 1 ? "e" : "ce"] at difficulty [difficulty] ([details.Join(", ")])."

/// roll with the most successes
/datum/roundend_event/roll/best

/// roll with the worst botch
/datum/roundend_event/roll/worst
	css_class = "roundend_botch"

/// records a roll if its the best or worst of the round so far - we check before making a datum so this stays cheap
/proc/roundend_record_roll(mob/living/roller, bumper, successes, bonus, auto_successes, difficulty, list/rolled_dice)
	if(!successes || !roundend_tracks_mind(roller?.mind))
		return
	var/roll_type = successes > 0 ? /datum/roundend_event/roll/best : /datum/roundend_event/roll/worst
	var/datum/roundend_event/roll/current = get_roundend_event(roll_type)
	if(current && abs(successes) <= abs(current.successes))
		return
	set_roundend_event(new roll_type(roller, bumper, successes, bonus, auto_successes, difficulty, rolled_dice))
