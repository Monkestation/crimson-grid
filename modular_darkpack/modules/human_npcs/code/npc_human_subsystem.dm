SUBSYSTEM_DEF(humannpcpool)
	name = "Human NPC Pool"
	ss_flags = SS_BACKGROUND
	priority = FIRE_PRIORITY_NPC
	runlevels = RUNLEVEL_GAME
	wait = 5 SECONDS

	var/replacements_per_fire = 3

	dependencies = list(
		/datum/controller/subsystem/mapping,
		/datum/controller/subsystem/atoms,
	)

/datum/controller/subsystem/humannpcpool/Initialize()
	try_repopulate()
	return SS_INIT_SUCCESS

/datum/controller/subsystem/humannpcpool/stat_entry(msg)
	msg = "NPCS:[length(GLOB.human_npc_list)] Living: [length(GLOB.alive_human_npc_list)]"
	return ..()


/datum/controller/subsystem/humannpcpool/fire(resumed)
	try_repopulate(replacements_per_fire)

/datum/controller/subsystem/humannpcpool/proc/try_repopulate(limit = INFINITY)
	if(!length(GLOB.npc_spawn_points))
		return

	var/missing = SSmapping.current_map.max_npcs - length(GLOB.alive_human_npc_list)
	for(var/index in 1 to min(missing, limit))
		var/atom/chosen_spawn_point = pick(GLOB.npc_spawn_points)
		var/creating_npc = pick(
			/mob/living/carbon/human/npc/poor,
			/mob/living/carbon/human/npc/average,
			/mob/living/carbon/human/npc/rich,
			/mob/living/carbon/human/npc/police,
			/mob/living/carbon/human/npc/bandit,
		)
		new creating_npc(get_turf(chosen_spawn_point))

/datum/controller/subsystem/humannpcpool/proc/register_wanted(mob/living/carbon/human/criminal)
	if(QDELETED(criminal) || (criminal in GLOB.wanted_humans))
		return
	GLOB.wanted_humans += criminal
	RegisterSignal(criminal, COMSIG_QDELETING, PROC_REF(on_wanted_qdeleting), override = TRUE)

/datum/controller/subsystem/humannpcpool/proc/on_wanted_qdeleting(datum/source)
	SIGNAL_HANDLER
	GLOB.wanted_humans -= source
