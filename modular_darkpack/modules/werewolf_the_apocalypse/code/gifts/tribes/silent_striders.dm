/datum/action/cooldown/power/gift/speed_of_thought
	name = "Speed of Thought"
	desc = "The Garou doubles her running speed."
	button_icon_state = "smooth_move"

	gnosis_cost = 1

	rank = 1

/datum/action/cooldown/power/gift/speed_of_thought/Activate(atom/target)
	. = ..()
	var/mob/living/living_owner = astype(owner)
	living_owner?.apply_status_effect(/datum/status_effect/speed_of_thought)


/datum/status_effect/speed_of_thought
	id = "speed_of_thought"
	duration = 1 SCENES

	status_type = STATUS_EFFECT_UNIQUE

	alert_type = /atom/movable/screen/alert/status_effect/gift/speed_of_thought

/datum/status_effect/speed_of_thought/on_apply()
	. = ..()
	owner.add_movespeed_modifier(/datum/movespeed_modifier/speed_of_thought)

/datum/status_effect/speed_of_thought/on_remove()
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/speed_of_thought)
	return ..()


/atom/movable/screen/alert/status_effect/gift/speed_of_thought
	name = /datum/action/cooldown/power/gift/speed_of_thought::name
	desc = /datum/action/cooldown/power/gift/speed_of_thought::desc
	overlay_state = /datum/action/cooldown/power/gift/speed_of_thought::button_icon_state


/datum/movespeed_modifier/speed_of_thought
	multiplicative_slowdown = -0.5


/datum/action/cooldown/power/gift/visions_of_duat
	name = "Visions of Duat"
	desc = "Spend one Gnosis and roll Perception + Occult to see and hear nearby ghosts for the rest of the scene."
	button_icon_state = "visions_of_duat"
	cooldown_time = 10 SECONDS
	handles_cooldown = TRUE
	gnosis_cost = 1
	rank = 1

/datum/storyteller_roll/gift/visions_of_duat
	bumper_text = /datum/action/cooldown/power/gift/visions_of_duat::name
	applicable_stats = list(STAT_PERCEPTION, STAT_OCCULT)
	difficulty = 7
	roll_output_type = ROLL_FLAG_ROLLER

/datum/action/cooldown/power/gift/visions_of_duat/Grant(mob/granted_to)
	if(granted_to && owner == granted_to)
		return
	. = ..()
	if(granted_to && owner == granted_to)
		RegisterSignal(granted_to, COMSIG_LIVING_STATUS_REMOVED, PROC_REF(on_status_removed))

/datum/action/cooldown/power/gift/visions_of_duat/Remove(mob/removed_from)
	UnregisterSignal(removed_from, COMSIG_LIVING_STATUS_REMOVED)
	return ..()

/datum/action/cooldown/power/gift/visions_of_duat/IsAvailable(feedback)
	. = ..()
	if(owner?.has_status_effect(/datum/status_effect/visions_of_duat))
		if(feedback)
			to_chat(owner, span_warning("[name] is already active!"))
		return FALSE

/datum/action/cooldown/power/gift/visions_of_duat/proc/on_status_removed(mob/living/source, datum/status_effect/removed_effect)
	SIGNAL_HANDLER
	if(istype(removed_effect, /datum/status_effect/visions_of_duat))
		StartCooldown()

/datum/action/cooldown/power/gift/visions_of_duat/Activate(atom/target)
	..()
	var/datum/storyteller_roll/gift/visions_of_duat/roll_datum = new()
	if(roll_datum.st_roll(owner) != ROLL_SUCCESS)
		return TRUE

	var/mob/living/living_owner = astype(owner)
	if(living_owner?.apply_status_effect(/datum/status_effect/visions_of_duat))
		build_all_button_icons(UPDATE_BUTTON_STATUS)
	return TRUE

/datum/status_effect/visions_of_duat
	id = "visions_of_duat"
	duration = 1 SCENES
	status_type = STATUS_EFFECT_UNIQUE
	alert_type = /atom/movable/screen/alert/status_effect/gift/visions_of_duat

/datum/status_effect/visions_of_duat/on_apply()
	. = ..()
	ADD_TRAIT(owner, TRAIT_GHOST_VISION, TRAIT_STATUS_EFFECT(id))
	ADD_TRAIT(owner, TRAIT_LOCAL_SIXTHSENSE, TRAIT_STATUS_EFFECT(id))
	owner.update_sight()
	owner.playsound_local(owner, 'modular_darkpack/modules/ritual_necromancy/sounds/necromancy1on.ogg', 50, FALSE)
	to_chat(owner, span_notice("You peek beyond the Shroud."))

/datum/status_effect/visions_of_duat/on_remove()
	REMOVE_TRAIT(owner, TRAIT_GHOST_VISION, TRAIT_STATUS_EFFECT(id))
	REMOVE_TRAIT(owner, TRAIT_LOCAL_SIXTHSENSE, TRAIT_STATUS_EFFECT(id))
	owner.update_sight()
	owner.playsound_local(owner, 'modular_darkpack/modules/ritual_necromancy/sounds/necromancy1off.ogg', 50, FALSE)
	to_chat(owner, span_warning("Your vision returns to the mortal realm."))
	return ..()

/atom/movable/screen/alert/status_effect/gift/visions_of_duat
	name = /datum/action/cooldown/power/gift/visions_of_duat::name
	desc = /datum/action/cooldown/power/gift/visions_of_duat::desc
	overlay_state = /datum/action/cooldown/power/gift/visions_of_duat::button_icon_state

