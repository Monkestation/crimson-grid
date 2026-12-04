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
	var/datum/lore_datum/lore_data
	var/datum/storyteller_roll/generic_roll/lore_roll
	// CG EDIT END

/datum/element/examine_lore/Attach(datum/target, lore_hint, lore)
	. = ..()

	src.lore_hint = lore_hint || span_notice("You can [EXAMINE_HINT("look closer")] to learn a little more about [target].")
	src.lore = lore
	// CG EDIT START - lore checks rolls
	if(lore_data.skill_list.len > 0) // This isnt the prettiest way of doing this, but is like this to make sure it modularizes cleanly into TG
		src.lore_roll = New(lore_data.skill_list,lore_data.roll_difficulty)
		src.lore_hint = lore_data.lore_info
		src.lore = lore_data.lore_text
	// CG EDIT END
	if(!lore)
		stack_trace("[type] initialized without lore! Double-check element addition?")
		return ELEMENT_INCOMPATIBLE

	RegisterSignal(target, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(target, COMSIG_ATOM_EXAMINE_MORE, PROC_REF(on_examine_more))


/datum/element/examine_lore/Detach(datum/source, ...)
	. = ..()
	// CG EDIT START - lore checks rolls
	qdel(lore_roll)
	// CG EDIT END
	UnregisterSignal(source, list(
		COMSIG_ATOM_EXAMINE,
		COMSIG_ATOM_EXAMINE_MORE,
	))

/datum/element/examine_lore/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += lore_hint

/datum/element/examine_lore/proc/on_examine_more(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	examine_list += "<i>[lore]</i>"
	// CG EDIT START - lore checks rolls
	if(lore_data.skill_list.len > 0)
		switch(lore_roll.st_roll(user, user))
			if(ROLL_SUCCESS)
				examine_list += "<i>[lore_data.lore_detail]</i>"
			if(ROLL_FAILURE,ROLL_BOTCH)
				if(lore_data.lore_detail_false) examine_list += "<i>[lore_data.lore_detail_false]</i>"
	//CG EDIT END
