/atom/movable
	var/violation_observer = FALSE
	COOLDOWN_DECLARE(masquerade_violation_cooldown)

/atom/movable/proc/toggle_masquerade_sensitivity(new_listening_state)
	// don't proceed if we're toggling to TRUE on something already listening
	if(!isnull(new_listening_state) && new_listening_state == violation_observer)
		return

	// if we don't pass an arg just flip the switch
	if(isnull(new_listening_state))
		violation_observer = !violation_observer
	else
		violation_observer = new_listening_state

	if(violation_observer)
		RegisterSignal(src, COMSIG_SEEN_MASQUERADE_VIOLATION, PROC_REF(on_observed_violation))
		RegisterSignal(src, COMSIG_MASQUERADE_REINFORCE, PROC_REF(on_masquerade_violation_reinforced))
		RegisterSignals(src, list(COMSIG_LIVING_DEATH, COMSIG_ALL_MASQUERADE_REINFORCE, COMSIG_QDELETING), PROC_REF(on_masquerade_witness_death))

	else
		UnregisterSignal(src, list(COMSIG_SEEN_MASQUERADE_VIOLATION, COMSIG_MASQUERADE_REINFORCE, COMSIG_LIVING_DEATH, COMSIG_ALL_MASQUERADE_REINFORCE, COMSIG_QDELETING))

/atom/movable/proc/on_masquerade_violation()
	if(!COOLDOWN_FINISHED(src, masquerade_violation_cooldown))
		return FALSE
	if(HAS_TRAIT(src, TRAIT_OBFUSCATED))
		return FALSE
	var/area/vtm/breacher_area = get_area(src)
	if(!istype(breacher_area, /area/vtm))
		return FALSE
	if(breacher_area.zone_type != ZONE_MASQUERADE)
		return FALSE
	var/breacher_id
	if(isliving(src) && !ismundane(src))
		var/mob/living/living_breacher = src
		breacher_id = REF(living_breacher.mind || living_breacher)
	for(var/atom/movable/moving_atom in view(DEFAULT_SIGHT_DISTANCE, loc)) // no, don't change this to viewers to try to be clever and skip some of the extra checks in `on_observed_violation`, otherwise you break any non-mobs using `toggle_masquerade_sensitivity`
		if(isliving(moving_atom))
			var/mob/living/living_breach_witness = moving_atom
			if(living_breach_witness.has_status_effect(/datum/status_effect/kissed) || living_breach_witness.has_status_effect(/datum/status_effect/delirium))
				continue
			if(breacher_id && living_breach_witness != src && living_breach_witness.stat < HARD_CRIT && ismundane(living_breach_witness) && !living_breach_witness.is_blind())
				living_breach_witness.mind?.add_round_stat(ROUND_STAT_BREACHES_WITNESSED, 1, breacher_id)
		if(!moving_atom.violation_observer)
			continue
		SEND_SIGNAL(moving_atom, COMSIG_SEEN_MASQUERADE_VIOLATION, src)
	COOLDOWN_START(src, masquerade_violation_cooldown, 1 TURNS)
	return TRUE

/atom/movable/proc/on_observed_violation(atom/source, atom/movable/player_breacher)
	SIGNAL_HANDLER

	if(!source || !player_breacher || ismundane(player_breacher)) //Humans cant break the masquerade. Because reasons.
		return FALSE
	if(HAS_TRAIT(player_breacher, TRAIT_OBFUSCATED))
		return FALSE
	if(SSmasquerade.has_open_breach(player_breacher, source))
		return FALSE

	if(isnpc(source))
		var/mob/living/carbon/human/npc/npc_source = source
		if(npc_source.client)
			return FALSE
		if(!ismundane(npc_source))
			return FALSE
		if(player_breacher.in_contents_of(/obj/structure/closet))
			return FALSE
		if(npc_source.stat == HARD_CRIT || IS_UNCONSCIOUS_AND_ALIVE(npc_source))
			return FALSE
		if(npc_source.is_blind())
			return FALSE
		// byond can be jank and have one-way vision at corners for some reason????? so uh. let's try to prevennt that.
		if(!is_in_sight(npc_source, player_breacher) || !(player_breacher in view(DEFAULT_SIGHT_DISTANCE, npc_source)))
			return FALSE

	if(isliving(source))
		var/mob/living/mob_parent = source
		if(mob_parent.stat == DEAD)
			return FALSE
		if(mob_parent.has_status_effect(/datum/status_effect/quelled))
			return FALSE
		if(!INCAPACITATED_IGNORING(mob_parent, INCAPABLE_RESTRAINTS))
			mob_parent.face_atom(player_breacher)
	source.observe_masquerade_violation(player_breacher)

	var/mutable_appearance/alert = mutable_appearance('icons/obj/storage/closet.dmi', "cardboard_special")
	SET_PLANE_EXPLICIT(alert, ABOVE_LIGHTING_PLANE, source)
	var/atom/movable/flick_visual/exclamation = source.flick_overlay_view(alert, 1 SECONDS)
	exclamation.alpha = 0
	exclamation.pixel_x = -source.pixel_x
	animate(exclamation, pixel_z = 32, alpha = 255, time = 0.5 SECONDS, easing = ELASTIC_EASING)

	source.AddComponent(/datum/component/masquerade_hud, player_breacher)
	SSmasquerade.masquerade_breach(source, player_breacher, (isliving(source) ? MASQUERADE_REASON_NPC : MASQUERADE_REASON_OBJECT))
	RegisterSignals(player_breacher, list(COMSIG_LIVING_DEATH, COMSIG_QDELETING), PROC_REF(on_breacher_death), override = TRUE) // override is for breaching multiple times on the same violation observer - on_breacher_death handles all violations, not just the breach created here, so we only need one register

	return TRUE

/atom/movable/proc/on_masquerade_violation_reinforced(atom/source, atom/movable/player_breacher)
	SIGNAL_HANDLER

	for(var/breach in SSmasquerade.masquerade_breachers)
		if(breach[1] != player_breacher)
			continue
		if(breach[2] != src)
			continue
		SEND_SIGNAL(src, COMSIG_MASQUERADE_HUD_DELETE, player_breacher)
		SSmasquerade.masquerade_reinforce(src, player_breacher)
		src.observe_masquerade_reinforce(player_breacher)
		UnregisterSignal(player_breacher, COMSIG_LIVING_DEATH)

		return TRUE

/atom/movable/proc/on_masquerade_witness_death()
	SIGNAL_HANDLER

	for(var/breach in SSmasquerade.masquerade_breachers)
		var/mob/living/player_breacher = breach[1]
		var/atom/breach_witness = breach[2]
		if(breach_witness != src)
			continue
		SEND_SIGNAL(src, COMSIG_MASQUERADE_HUD_DELETE, player_breacher)
		SSmasquerade.masquerade_reinforce(src, player_breacher)
		observe_masquerade_reinforce(player_breacher)
		UnregisterSignal(player_breacher, COMSIG_LIVING_DEATH)

// er... yuck. remind me to rewrite this.
/atom/movable/proc/on_breacher_death(mob/living/dead_breacher, gibbed)
	SIGNAL_HANDLER

	for(var/breach in SSmasquerade.masquerade_breachers)
		if(breach[1] != dead_breacher)
			continue
		if(breach[2] != src)
			continue
		SEND_SIGNAL(src, COMSIG_MASQUERADE_HUD_DELETE, dead_breacher)
		SSmasquerade.masquerade_reinforce(src, dead_breacher)
		observe_masquerade_reinforce(dead_breacher)
		UnregisterSignal(dead_breacher, COMSIG_LIVING_DEATH)

/atom/proc/observe_masquerade_violation(player_breacher)
	do_alert_animation()
	if(get_werewolf_splat(player_breacher))
		to_chat(player_breacher, span_userdanger(span_bold("VEIL VIOLATION")))
		playsound(player_breacher, 'modular_darkpack/modules/masquerade/sound/veil_violation.ogg', 50, FALSE, -5)
		return
	playsound(player_breacher, 'modular_darkpack/modules/masquerade/sound/masquerade_violation.ogg', 50, FALSE, -5)
	to_chat(player_breacher, span_userdanger(span_bold("MASQUERADE VIOLATION")))

/atom/proc/observe_masquerade_reinforce(player_breacher)
	if(get_werewolf_splat(player_breacher))
		to_chat(player_breacher, span_big(span_boldnicegreen("VEIL REINFORCED")))
		playsound(player_breacher, 'modular_darkpack/modules/masquerade/sound/humanity_gain.ogg', 50, FALSE, -5)
		return
	to_chat(player_breacher, span_big(span_boldnicegreen("MASQUERADE REINFORCED")))
	playsound(player_breacher, 'modular_darkpack/modules/masquerade/sound/masquerade_reinforce.ogg', 50, FALSE, -5)
