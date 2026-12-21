/datum/discipline_power/serpentis/the_form_of_the_cobra/pre_activation_checks()
	. = ..()
	if(do_after(owner, 1 FAST_TURNS, timed_action_flags = IGNORE_USER_LOC_CHANGE|IGNORE_HELD_ITEM, interaction_key = disc_interaction_key)) //Standardizing with Protean making faster cause no isnta shift
		return TRUE
	else
		to_chat(owner, span_warning("You are unable to transform!"))
		return FALSE

/datum/discipline_power/serpentis/the_form_of_the_cobra/deactivate()
	UnregisterSignal(owner, COMSIG_LIVING_RETURNED_FROM_SHAPESHIFT)
	cobra_form.Remove(owner)
	QDEL_NULL(cobra_form)
	. = ..()
  //1 turn is 5 seconds 1 fast_turn is 3
	owner.Immobilize(1 FAST_TURNS)
	owner.do_jitter_animation(1 TURNS) //standardizing with Potence who had 15 seconds
