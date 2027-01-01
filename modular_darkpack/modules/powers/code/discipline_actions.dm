/datum/action/discipline
	check_flags = NONE
	background_icon_state = "bg_discipline"
	button_icon = 'modular_darkpack/modules/powers/icons/actions.dmi'
	button_icon_state = "bloodheal"
	overlay_icon = 'modular_darkpack/master_files/icons/mob/actions/backgrounds.dmi'

	vampiric = TRUE
	var/datum/discipline/discipline
	var/targeting = FALSE

/datum/action/discipline/New(Target, datum/discipline/discipline)
	. = ..()

	src.discipline = discipline

	name = discipline.current_power.name
	desc = discipline.current_power.desc

	button_icon = discipline.icon // CRIMSON GRID ADD: DARK THAUMATURGY
	button_icon_state = discipline.icon_state
	overlay_icon_state = "1"

/datum/action/discipline/create_button(mob/viewer)
	var/atom/movable/screen/movable/action_button/button = ..()
	button.maptext = ""
	button.maptext_x = 4
	button.maptext_y = 4
	button.maptext_width = 32
	button.maptext_height = 16
	return button

/datum/action/discipline/update_button_status(atom/movable/screen/movable/action_button/button, force = FALSE)
	. = ..()
	var/datum/discipline_power/current_disc = discipline?.current_power
	if(!current_disc)
		button.maptext = ""
		STOP_PROCESSING(SSfastprocess, src)
		return

	var/dur_time = current_disc.get_duration()
	var/cd_time = current_disc.get_cooldown()

	var/time_left = 0
	var/using_color
	if(dur_time)
		time_left = dur_time
		using_color = COLOR_GREEN
	else if(cd_time && !current_disc.active)
		time_left = cd_time
		using_color = COLOR_RED

	if(!owner || time_left == 0)
		button.maptext = ""
		STOP_PROCESSING(SSfastprocess, src)
	else
		var/using_time = round(time_left/10, 0.1)
		button.maptext = MAPTEXT_TINY_UNICODE("<span style='color: [using_color]'>[using_time]</span>")
		START_PROCESSING(SSfastprocess, src)

/datum/action/discipline/process(seconds_per_tick)
	build_all_button_icons(UPDATE_BUTTON_STATUS)

/datum/action/discipline/Grant(mob/M)
	. = ..()
	discipline.assign(M)

	register_to_availability_signals()

/datum/action/discipline/Destroy()
	STOP_PROCESSING(SSfastprocess, src)
	. = ..()
	QDEL_NULL(discipline)

/datum/action/discipline/Remove(mob/owner)
	if(discipline)
		discipline.post_loss()
	end_targeting()
	if(owner)
		UnregisterSignal(owner, list(
			SIGNAL_ADDTRAIT(TRAIT_TORPOR),
			SIGNAL_REMOVETRAIT(TRAIT_TORPOR),
			SIGNAL_ADDTRAIT(TRAIT_KNOCKEDOUT),
			SIGNAL_REMOVETRAIT(TRAIT_KNOCKEDOUT),
			SIGNAL_ADDTRAIT(TRAIT_INCAPACITATED),
			SIGNAL_REMOVETRAIT(TRAIT_INCAPACITATED),
			SIGNAL_ADDTRAIT(TRAIT_IMMOBILIZED),
			SIGNAL_REMOVETRAIT(TRAIT_IMMOBILIZED),
			SIGNAL_ADDTRAIT(TRAIT_FLOORED),
			SIGNAL_REMOVETRAIT(TRAIT_FLOORED),
			SIGNAL_ADDTRAIT(TRAIT_MUTE),
			SIGNAL_REMOVETRAIT(TRAIT_MUTE),
			SIGNAL_ADDTRAIT(TRAIT_HANDS_BLOCKED),
			SIGNAL_REMOVETRAIT(TRAIT_HANDS_BLOCKED),
			SIGNAL_ADDTRAIT(TRAIT_PACIFISM),
			SIGNAL_REMOVETRAIT(TRAIT_PACIFISM),
		))
	return ..()

/datum/action/discipline/proc/register_to_availability_signals()
	//this should only go through if it's the first Discipline gained by the mob
	for (var/datum/action/action in owner.actions)
		if (action == src)
			continue
		if (istype(action, /datum/action/discipline))
			return

	//irrelevant for NPCs
	if (!owner.client)
		return

	var/list/relevant_signals = list(
		SIGNAL_ADDTRAIT(TRAIT_TORPOR),
		SIGNAL_REMOVETRAIT(TRAIT_TORPOR),
		SIGNAL_ADDTRAIT(TRAIT_KNOCKEDOUT),
		SIGNAL_REMOVETRAIT(TRAIT_KNOCKEDOUT),
		SIGNAL_ADDTRAIT(TRAIT_INCAPACITATED),
		SIGNAL_REMOVETRAIT(TRAIT_INCAPACITATED),
		SIGNAL_ADDTRAIT(TRAIT_IMMOBILIZED),
		SIGNAL_REMOVETRAIT(TRAIT_IMMOBILIZED),
		SIGNAL_ADDTRAIT(TRAIT_FLOORED),
		SIGNAL_REMOVETRAIT(TRAIT_FLOORED),
		SIGNAL_ADDTRAIT(TRAIT_MUTE),
		SIGNAL_REMOVETRAIT(TRAIT_MUTE),
		SIGNAL_ADDTRAIT(TRAIT_HANDS_BLOCKED),
		SIGNAL_REMOVETRAIT(TRAIT_HANDS_BLOCKED),
		SIGNAL_ADDTRAIT(TRAIT_PACIFISM),
		SIGNAL_REMOVETRAIT(TRAIT_PACIFISM),
	)

	RegisterSignals(owner, relevant_signals, PROC_REF(update_owner_action_buttons))

/datum/action/discipline/proc/update_owner_action_buttons()
	owner.update_mob_action_buttons()

/datum/action/discipline/IsAvailable(feedback)
	return discipline.current_power?.can_activate_untargeted(feedback)

/datum/action/discipline/proc/trigger_level(mob/user, level, trigger_flags)
	// This proc is for specific levels only, unlike switch_level() it should never roll over to 1 or the max level
	if (discipline.level < level || level < 0)
		return

	switch_level(level - discipline.level_casting, TRUE)
	return Trigger(user, trigger_flags)

/datum/action/discipline/Trigger(mob/clicker, trigger_flags)
	. = ..()
	if(!.)
		return

	build_all_button_icons(UPDATE_BUTTON_STATUS)

	//easy de-targeting
	if (targeting)
		end_targeting()
		. = FALSE
		return .

	//cancel targeting of other Disciplines when one is activated
	for (var/datum/action/action in owner.actions)
		if (istype(action, /datum/action/discipline))
			var/datum/action/discipline/other_discipline = action
			other_discipline.end_targeting()

	//ensure it's actually possible to trigger this
	if (!discipline?.current_power || !isliving(owner))
		. = FALSE
		return .

	var/datum/discipline_power/power = discipline.current_power
	if (power.active) //deactivation logic
		if (power.cancelable || power.toggled)
			power.try_deactivate(direct = TRUE, alert = TRUE)
		else
			to_chat(owner, span_warning("[power] is already active!"))
	else //activate
		if (power.target_type == NONE) //self activation
			power.try_activate()
		else //ranged targeted activation
			begin_targeting()

	build_all_button_icons(UPDATE_BUTTON_STATUS)

	return .

/datum/action/discipline/proc/switch_level(to_advance = 1)
	SEND_SOUND(owner, sound('modular_darkpack/modules/deprecated/sounds/highlight.ogg', volume = 50))

	if (discipline.level_casting + to_advance > length(discipline.known_powers))
		discipline.level_casting = 1
	else if (discipline.level_casting + to_advance < 1)
		discipline.level_casting = length(discipline.known_powers)
	else
		discipline.level_casting += to_advance

	if (targeting)
		end_targeting()

	discipline.update_current_power()
	refresh_power_display()

// Update name, desc, and icon to the new power's
/datum/action/discipline/proc/refresh_power_display()
	name = discipline.current_power?.name || discipline.name
	desc = discipline.current_power?.desc || discipline.desc

	overlay_icon_state = num2text(discipline.level_casting)

	build_all_button_icons()

/datum/action/discipline/proc/end_targeting()
	var/client/client = owner?.client
	if (!client)
		return
	if (!targeting)
		return

	UnregisterSignal(owner, COMSIG_MOB_CLICKON)
	targeting = FALSE
	client.mouse_override_icon = initial(client.mouse_override_icon)
	owner.update_mouse_pointer()

/datum/action/discipline/proc/handle_click(mob/source, atom/target, click_parameters)
	SIGNAL_HANDLER

	var/list/modifiers = params2list(click_parameters)

	//ensure we actually need a target, or cancel on right click
	if (!targeting || modifiers[RIGHT_CLICK])
		SEND_SOUND(owner, sound('modular_darkpack/modules/deprecated/sounds/highlight.ogg', volume = 50))
		end_targeting()
		return

	//actually try to use the Discipline on the target
	ASYNC
		if (discipline.current_power.try_activate(target))
			end_targeting()

	return COMSIG_MOB_CANCEL_CLICKON

/datum/action/discipline/proc/begin_targeting()
	var/client/client = owner?.client
	if (!client)
		return
	if (targeting)
		return
	if (!discipline.current_power.can_activate_untargeted(TRUE))
		return
	SEND_SOUND(owner, sound('modular_darkpack/modules/deprecated/sounds/highlight.ogg', volume = 50))
	RegisterSignal(owner, COMSIG_MOB_CLICKON, PROC_REF(handle_click))
	targeting = TRUE
	client.mouse_override_icon = 'modular_darkpack/modules/deprecated/icons/effects/mouse_pointers/discipline.dmi'
	owner.update_mouse_pointer()

/datum/action/discipline/proc/select()
	background_icon_state = "bg_discipline_selected"
	build_all_button_icons()
	SEND_SOUND(owner, sound('modular_darkpack/modules/deprecated/sounds/highlight.ogg', volume = 50))

/datum/action/discipline/proc/unselect(swapping = TRUE)
	background_icon_state = "bg_discipline"
	build_all_button_icons()
	// If you're activating another at the same time, this isn't necessary
	if (!swapping)
		SEND_SOUND(owner, sound('modular_darkpack/modules/deprecated/sounds/highlight.ogg', volume = 50))

// YO this sucks.
/atom/movable/screen/movable/action_button/Click(location, control, params)
	if(istype(linked_action, /datum/action/discipline))
		var/list/modifiers = params2list(params)

		//increase on right click, decrease on shift right click
		if(LAZYACCESS(modifiers, RIGHT_CLICK))
			var/datum/action/discipline/discipline = linked_action
			if (LAZYACCESS(modifiers, "alt"))
				discipline.switch_level(-1)
			else
				discipline.switch_level(1)
			return
		//TODO: middle click to swap loadout
	. = ..()

// CRIMSON EDIT ADD START - Discipline Active Indicator
/datum/action/discipline/is_action_active(atom/movable/screen/movable/action_button/current_button)
	for(var/datum/discipline_power/power as anything in discipline?.known_powers)
		if(power.active)
			return TRUE
	return FALSE

/datum/action/discipline/build_button_icon(atom/movable/screen/movable/action_button/button, update_flags = ALL, force = FALSE)
	. = ..()

	if(!button)
		return

	var/wants_glow = is_action_active(button)
	if(wants_glow == !isnull(button.get_filter("discipline_active")))
		return

	if(wants_glow)
		button.add_filter("discipline_active", 2, outline_filter(color = COLOR_GOLD, size = 1))
	else
		button.remove_filter("discipline_active")
// CRIMSON EDIT ADD END - Discipline Active Indicator
