//Holds associated lists of walls and bouncers in a single permission network.
/datum/vip_barrier_perm
	var/name
	var/list/linked_barriers = list()
	var/list/linked_bouncers = list()
	var/actively_guarded = FALSE

	var/guard_recheck_lag = 1 SECONDS

	//people the guards have determined can pass anyways
	var/list/allow_list = list()

	//people the guards have decided to deny no matter what
	var/list/block_list = list("Unknown")


/datum/vip_barrier_perm/New(protected_zone_id)
	name = protected_zone_id

//registers bouncer with the perms
/datum/vip_barrier_perm/proc/add_bouncer(mob/living/carbon/human/npc/bouncer/target_bouncer)
	if(!target_bouncer.ai_controller || (target_bouncer in linked_bouncers))
		return
	linked_bouncers += target_bouncer
	RegisterSignals(target_bouncer, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH), PROC_REF(remove_bouncer))
	RegisterSignal(target_bouncer.ai_controller, COMSIG_AI_CONTROLLER_UNPOSSESSED_PAWN, PROC_REF(on_guard_unpossessed))
	target_bouncer.ai_controller.set_blackboard_key(BB_BOUNCER_LINKED_PERMS, src)
	target_bouncer.refresh_guarding_state()

/datum/vip_barrier_perm/proc/on_guard_unpossessed(datum/ai_controller/source)
	SIGNAL_HANDLER
	remove_bouncer(source.pawn)

/datum/vip_barrier_perm/proc/remove_bouncer(mob/living/carbon/human/target_bouncer)
	SIGNAL_HANDLER

	if(target_bouncer.ai_controller)
		UnregisterSignal(target_bouncer.ai_controller, COMSIG_AI_CONTROLLER_UNPOSSESSED_PAWN)
		target_bouncer.ai_controller.set_blackboard_key(BB_BOUNCER_IS_GUARDING, FALSE)
		target_bouncer.ai_controller.clear_blackboard_key(BB_BOUNCER_LINKED_PERMS)
	linked_bouncers -= target_bouncer
	UnregisterSignal(target_bouncer, list(COMSIG_QDELETING, COMSIG_LIVING_DEATH))
	check_barrier_guarded()

//registers barrier with the perms
/datum/vip_barrier_perm/proc/add_barrier(target_barrier)
	linked_barriers += target_barrier
	RegisterSignal(target_barrier, COMSIG_BARRIER_NOTIFY_GUARD_BLOCKED, PROC_REF(notify_guard_blocked))
	RegisterSignal(target_barrier, COMSIG_BARRIER_NOTIFY_GUARD_ENTRY, PROC_REF(notify_guard_entry))


/datum/vip_barrier_perm/proc/check_barrier_guarded()
	var/barrier_is_guarded = FALSE

	for(var/mob/living/carbon/human/npc/linked_bouncer in linked_bouncers)
		if(!linked_bouncer.ai_controller?.blackboard[BB_BOUNCER_IS_GUARDING])
			continue
		barrier_is_guarded = TRUE
		break

	if(!actively_guarded && barrier_is_guarded)
		actively_guarded = TRUE
		for(var/obj/effect/vip_barrier/barrier in linked_barriers)
			barrier.update_icon()

	else if (actively_guarded && !barrier_is_guarded)
		actively_guarded = FALSE
		for(var/obj/effect/vip_barrier/barrier in linked_barriers)
			barrier.update_icon()

//=============================================================================
//Procs for communication between barriers and bouncers
/datum/vip_barrier_perm/proc/notify_guard_entry(datum/source, mob/target_mob)
	SIGNAL_HANDLER
	if(!linked_bouncers.len)
		return
	var/mob/living/carbon/human/npc/target_bouncer = pick(linked_bouncers)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TARGET, target_mob)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TYPE, "entry_phrases")

/datum/vip_barrier_perm/proc/notify_guard_blocked(datum/source, mob/target_mob)
	SIGNAL_HANDLER
	if(!linked_bouncers.len)
		return
	if(prob(80))
		return
	var/mob/living/carbon/human/npc/target_bouncer = pick(linked_bouncers)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TARGET, target_mob)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TYPE, "denial_phrases")

/datum/vip_barrier_perm/proc/notify_guard_police_denial(mob/target_mob)
	if(!linked_bouncers.len)
		return
	var/mob/living/carbon/human/npc/target_bouncer = pick(linked_bouncers)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TARGET, target_mob)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TYPE, "police_block_phrases")

/datum/vip_barrier_perm/proc/notify_guard_blocked_denial(mob/target_mob)
	if(!linked_bouncers.len)
		return
	var/mob/living/carbon/human/npc/target_bouncer = pick(linked_bouncers)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TARGET, target_mob)
	target_bouncer.ai_controller?.set_blackboard_key(BB_BOUNCER_SPEECH_TYPE, "block_phrases")

/datum/vip_barrier_perm/proc/notify_barrier_social_bypass(mob/user, mob/bouncer, used_badge, used_stat)
	if(!length(linked_barriers) || !isliving(user))
		return
	var/obj/effect/vip_barrier/target_barrier = linked_barriers[1]
	target_barrier.handle_social_bypass(user, bouncer, used_badge, used_stat)
