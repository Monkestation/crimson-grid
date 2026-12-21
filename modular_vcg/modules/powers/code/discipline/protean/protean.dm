/datum/discipline_power/protean/shape_of_the_beast/pre_activation_checks(atom/target)
	. = ..()
  //1 fast turn is 3 seconds
	if(do_after(owner, 1 FAST_TURNS, timed_action_flags = IGNORE_USER_LOC_CHANGE|IGNORE_HELD_ITEM, interaction_key = disc_interaction_key)) //was 3 fast turns now 1
		return TRUE
	else
		to_chat(owner, span_warning("You are unable to transform!"))
		return FALSE
/datum/discipline_power/protean/shape_of_the_beast/deactivate()
	UnregisterSignal(owner, COMSIG_LIVING_RETURNED_FROM_SHAPESHIFT)
	gangy_form.Remove(owner)
	QDEL_NULL(gangy_form)
	. = ..()
	//1 turn is 5 seconds
	owner.Stun(1 FAST_TURNS) //was 1 TURN now 3 seconds
	owner.do_jitter_animation(1 TURN) //was 15 seconds (manual timer) Now 1 turn to standardize it (5 seconds) with settites who had 1 fast turn (They are also going to be 1 turn)

/datum/discipline_power/protean/mist_form/pre_activation_checks(atom/target)
	. = ..()
		//1 fast turn is 3 seconds
	if(do_after(owner, 2 FAST_TURNS, timed_action_flags = IGNORE_USER_LOC_CHANGE|IGNORE_HELD_ITEM, interaction_key = disc_interaction_key)) //Was 3 lowered by 1 fast turn to 6 seconds but should still be longer then beast form
		return TRUE
	else
		to_chat(owner, span_warning("You are unable to transform!"))
		return FALSE
/datum/discipline_power/protean/mist_form/deactivate()
	UnregisterSignal(owner, COMSIG_LIVING_RETURNED_FROM_SHAPESHIFT)
	. = ..()
		mist_form.Remove(owner)
		QDEL_NULL(mist_form)
		owner.Stun(1 FAST_TURNS) //was 1 TURN now 3 seconds
		owner.do_jitter_animation(1 TURN) //was 15 seconds (manual timer) Now 1 turn to standardize it (5 seconds) with settites who had 1 fast turn (They are also going to be 1 turn)
		//was done to standardize
