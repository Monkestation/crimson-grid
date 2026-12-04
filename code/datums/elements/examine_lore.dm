/// A simple element for adding additional lore to things. Examine more? More like examine *lore*.
/// Yes, the name's a pun, I'm sorry, I thought it was funny at the moment.
/datum/element/examine_lore
	element_flags = ELEMENT_BESPOKE
	argument_hash_start_idx = 2
	/// The message we add to items to denote that we have cool lore to read.
	var/lore_hint
	/// Our lore. In order to match descriptions on items, this should be considered to be pre-italicized.
	var/lore
	// CG EDIT START - lore checks rolls
	var/lore_extra
	var/lore_extra_fail
	var/list/lore_skills = list()
	var/lore_diff = 5
	var/list/won_rolls = list()
	var/list/lost_rolls = list()
	// CG EDIT END

	// CG EDIT START - lore checks rolls
/datum/element/examine_lore/Attach(datum/target, lore_hint, lore, lore_extra, lore_extra_fail, lore_skills, lore_diff)
	// CG EDIT END
	. = ..()

	src.lore_hint = lore_hint || span_notice("You can [EXAMINE_HINT("look closer")] to learn a little more about [target].")
	src.lore = lore
	// CG EDIT START - lore checks rolls
	src.lore_extra = lore_extra
	src.lore_extra_fail = lore_extra_fail
	src.lore_skills = lore_skills
	src.lore_diff = lore_diff
	// CG EDIT END
	if(!lore)
		stack_trace("[type] initialized without lore! Double-check element addition?")
		return ELEMENT_INCOMPATIBLE

	RegisterSignal(target, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(target, COMSIG_ATOM_EXAMINE_MORE, PROC_REF(on_examine_more))


/datum/element/examine_lore/Detach(datum/source, ...)
	. = ..()
	UnregisterSignal(source, list(
		COMSIG_ATOM_EXAMINE,
		COMSIG_ATOM_EXAMINE_MORE,
	))

/datum/element/examine_lore/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += lore_hint

/datum/element/examine_lore/proc/on_examine_more(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	// CG EDIT START - lore checks rolls
	var/roll_result
	if(won_rolls.Find(src) == 0 && lost_rolls.Find(src) == 0)
		if(lore_skills.len > 0)
			var/datum/storyteller_roll/generic_roll/lore_roll
			lore_roll = new(lore_skills,lore_diff,title = "lore roll")
			roll_result = lore_roll.st_roll(user, user)
	//CG EDIT END
	examine_list += "<i>[lore]</i>"
	// CG EDIT START - lore checks rolls
	if(won_rolls.Find(src) == 0 && lost_rolls.Find(src) == 0)
		if(roll_result)
			switch(roll_result)
				if(ROLL_SUCCESS)
					examine_list += "<i>[lore_extra]</i>"
					won_rolls.Add(src)
				if(ROLL_FAILURE,ROLL_BOTCH)
					examine_list += "<i>[lore_extra_fail]</i>"
					lost_rolls.Add(src)
		else
			examine_list += "<i>[lore_extra]</i>"
	else
		if(won_rolls.Find(src) == 1) examine_list += "<i>[lore_extra]</i>"
		if(lost_rolls.Find(src) == 1) examine_list += "<i>[lore_extra_fail]</i>"

	//CG EDIT END
