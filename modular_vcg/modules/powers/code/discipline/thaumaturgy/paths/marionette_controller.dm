/datum/martionatte_controller
	/// Weakref of the original body of the caster
	var/datum/weakref/original_body
	/// We save caster ckey and mind to avoid confusion when handling ending the ability
	var/caster_ckey
	var/caster_mind
	/// Weakref of the body caster is controlling
	var/datum/weakref/controlled_body
	/// Weakref of observer mob
	var/datum/weakref/the_observer
	/// Are we currently active?
	var/active = FALSE
	/// Stored action to swap bodies
	var/datum/action/swap_marionette_bodies/swap_bodies
	var/datum/action/end_marionette/end_action

/datum/martionatte_controller/New(mob/living/carbon/human/caster, mob/living/carbon/human/controlled)
	original_body = WEAKREF(caster)
	controlled_body = WEAKREF(controlled)

	caster_ckey = caster.ckey
	caster_mind = caster.mind

	// Timer serves purpose of actually letting the discipline deactivate
	// But also let the target attempt to move out of it's range
	to_chat(controlled, span_userdanger("You feel like someone is trying to overtake your actions!"))
	addtimer(CALLBACK(src, PROC_REF(start_ability)), 3 SECONDS)

/datum/martionatte_controller/proc/start_ability()
	var/mob/living/carbon/human/caster = original_body?.resolve()
	var/mob/living/carbon/human/controlled = controlled_body?.resolve()

	if(!check_can_see(caster, controlled))
		controlled.possessed = FALSE
		qdel(src)
		return FALSE

	// If by the time we start we or our targets died, return
	if(caster.stat == DEAD || controlled.stat == DEAD)
		controlled.possessed = FALSE
		qdel(src)
		return FALSE

	var/mob/living/martionatte_observer/observer = new(controlled, src)
	the_observer = WEAKREF(observer)
	observer.ckey = controlled.ckey
	observer.name = controlled.real_name
	observer.real_name = controlled.real_name

	if(controlled.mind)
		observer.mind = controlled.mind

	controlled.ckey = caster_ckey
	controlled.mind = caster_mind

	// Action to swap bodies
	swap_bodies = new(src)
	swap_bodies.Grant(controlled)

	end_action = new(src)
	end_action.Grant(controlled)

	var/datum/action/seize_control/resistance = new(src)
	resistance.Grant(observer)
	active = TRUE
	log_combat(caster, controlled, "has used Marionette on")

	RegisterSignal(controlled, COMSIG_LIVING_DEATH, PROC_REF(handle_death))
	RegisterSignal(caster, COMSIG_LIVING_DEATH, PROC_REF(handle_death))

	RegisterSignal(controlled, COMSIG_LIVING_PRE_DICE_ROLLED, PROC_REF(on_controlled_dice_rolled))
	RegisterSignal(caster, COMSIG_LIVING_PRE_DICE_ROLLED, PROC_REF(on_controller_dice_rolled))

/datum/martionatte_controller/proc/end_ability()
	var/mob/living/carbon/human/caster = original_body?.resolve()
	var/mob/living/carbon/human/controlled = controlled_body?.resolve()

	to_chat(caster, span_warning("You withdraw from [controlled.real_name]'s mind and return to your own body."))

	caster.ckey = caster_ckey
	caster.mind = caster_mind

	var/mob/living/martionatte_observer/observer = the_observer?.resolve()
	if(observer?.ckey)
		controlled.ckey = observer.ckey
		if(observer.mind)
			controlled.mind = observer.mind
		to_chat(controlled, span_notice("Your consciousness returns to your own body as the foreign presence withdraws."))

	log_combat(caster, controlled, "Has ended Marionette ")
	controlled.possessed = FALSE
	cleanup()

/datum/martionatte_controller/proc/cleanup()
	var/mob/living/martionatte_observer/observer = the_observer?.resolve()
	var/mob/living/carbon/human/caster = original_body?.resolve()
	var/mob/living/carbon/human/controlled = controlled_body?.resolve()

	active = FALSE
	QDEL_NULL(swap_bodies)
	QDEL_NULL(end_action)
	UnregisterSignal(caster, list(COMSIG_LIVING_DEATH, COMSIG_LIVING_PRE_DICE_ROLLED))
	UnregisterSignal(controlled, list(COMSIG_LIVING_DEATH, COMSIG_LIVING_PRE_DICE_ROLLED))
	if(observer)
		for(var/datum/action/seize_control/action in observer.actions)
			action.Remove(action.owner)
			qdel(action)
		observer.controller = null
		qdel(observer)

	qdel(src)

// Both caster and the victim suffer +2 difficulty penalty to all actions
/datum/martionatte_controller/proc/on_controlled_dice_rolled(mob/living/roller, datum/storyteller_roll/roll_datum, atom/target, atom/using_item, bonus, difficulty)
	SIGNAL_HANDLER

	*difficulty += 2

/datum/martionatte_controller/proc/on_controller_dice_rolled(mob/living/roller, datum/storyteller_roll/roll_datum, atom/target, atom/using_item, bonus, difficulty)
	SIGNAL_HANDLER

	*difficulty += 2

/datum/martionatte_controller/proc/handle_death()
	SIGNAL_HANDLER

	end_ability()

/// This proc checks if we can still see our target
/datum/martionatte_controller/proc/check_can_see(mob/living/carbon/human/caster, mob/living/carbon/human/controlled)
	if(QDELETED(caster) | QDELETED(controlled))
		return FALSE
	if(caster.is_blind() || IS_UNCONSCIOUS(caster))
		return FALSE
	if(!can_see(caster, controlled, 8))
		return FALSE
	return TRUE

/mob/living/martionatte_observer
	name = "displaced consciousness"
	real_name = "displaced consciousness"
	var/datum/weakref/possessed_body
	var/datum/weakref/controller

/mob/living/martionatte_observer/Initialize(mapload, datum/possession_controller/possessor)
	if(iscarbon(loc))
		possessed_body = WEAKREF(loc)
		controller = WEAKREF(possessor)
	return ..()

/mob/living/martionatte_observer/Login()
	. = ..()
	if(!. || !client)
		return FALSE
	to_chat(src, span_warning("Your consciousness has been displaced from your body by a supernatural force. You can only observe as another mind controls your physical form."))
	to_chat(src, span_notice("You are helpless to act, but can still observe and think. Pray that the intruder releases control soon..."))

/mob/living/martionatte_observer/say(message,bubble_type,list/spans = list(),sanitize = TRUE,datum/language/language,ignore_spam = FALSE,forced,filterproof = FALSE,message_range = 7,datum/saymode/saymode,list/message_mods = list())
	return ..()

/mob/living/martionatte_observer/emote(act, m_type = null, message = null, intentional = FALSE)
	return ..()

// Action we use to swap between bodies to control them both
// Since Marionette lets you take both actions as yours AND the body you are controlling (unlike dom5)
// Janky but there isn't a better way to implement it
/datum/action/swap_marionette_bodies
	name = "Swap Bodies"
	desc = "Swap between controlling your original body and your victim."
	/// Weakref of our controller
	var/datum/weakref/controller

/datum/action/swap_marionette_bodies/New(datum/martionatte_controller/target_controller)
	controller = WEAKREF(target_controller)
	..()

/datum/action/swap_marionette_bodies/Trigger(mob/clicker, trigger_flags)
	. = ..()
	if(!.)
		return

	var/datum/martionatte_controller/our_controller = controller?.resolve()

	var/mob/living/carbon/human/caster = our_controller?.original_body?.resolve()
	var/mob/living/carbon/human/controlled = our_controller?.controlled_body?.resolve()

	if(!controlled || !caster)
		return
	var/mob/living/carbon/human/swapping_to
	if(owner == caster)
		swapping_to = controlled
	else
		swapping_to = caster

	swapping_to.ckey = our_controller?.caster_ckey
	swapping_to.mind = our_controller?.caster_mind

	our_controller?.end_action.Grant(swapping_to)
	our_controller?.swap_bodies.Grant(swapping_to)

// Action we use to temporary be able to control our body
/datum/action/seize_control
	name = "Attempt resistance"
	desc = "Attempt to temporary regain control of your actions."
	/// Weakref of our controller
	var/datum/weakref/controller

/datum/action/seize_control/New(datum/martionatte_controller/target_controller)
	controller = WEAKREF(target_controller)
	..()

/datum/action/seize_control/Trigger(mob/clicker, trigger_flags)
	. = ..()
	if(!.)
		return

	var/datum/martionatte_controller/our_controller = controller?.resolve()

	var/mob/living/martionatte_observer/observer = our_controller?.the_observer?.resolve()
	if(owner != observer)
		return

	var/mob/living/carbon/human/caster = our_controller?.original_body?.resolve()
	var/mob/living/carbon/human/controlled = our_controller?.controlled_body?.resolve()

	if(!controlled || !caster)
		return
	// Force the caster back into their original body
	caster.ckey = our_controller?.caster_ckey
	if(controlled.mind)
		caster.mind = our_controller?.caster_mind
	// And put the owner into the controlled body
	controlled.ckey = owner.ckey
	controlled.mind = owner.mind

	// Temporary remove actions
	our_controller?.swap_bodies.Remove(caster)
	our_controller?.swap_bodies.Remove(controlled)
	// Move end action to the caster
	our_controller?.end_action.Grant(caster)

	addtimer(CALLBACK(src, PROC_REF(return_to_body)), 10 SECONDS)

/// Returns us back to the observer body
/datum/action/seize_control/proc/return_to_body()
	var/datum/martionatte_controller/our_controller = controller?.resolve()
	// We stopped the control already
	if(!our_controller?.active)
		return

	var/mob/living/martionatte_observer/observer = our_controller?.the_observer?.resolve()
	var/mob/living/carbon/human/caster = our_controller?.original_body?.resolve()
	var/mob/living/carbon/human/controlled = our_controller?.controlled_body?.resolve()

	observer.ckey = controlled.ckey
	if(controlled.mind)
		observer.mind = controlled.mind

	our_controller?.swap_bodies.Grant(caster)

/datum/action/end_marionette
	name = "End control"
	/// Weakref of our controller
	var/datum/weakref/controller

/datum/action/end_marionette/New(datum/martionatte_controller/target_controller)
	controller = WEAKREF(target_controller)
	..()

/datum/action/end_marionette/Trigger(mob/clicker, trigger_flags)
	. = ..()
	if(!.)
		return

	var/datum/martionatte_controller/possessor = controller?.resolve()
	if(!possessor)
		Remove(owner)
		qdel(src)
		return FALSE
	possessor.end_ability()
