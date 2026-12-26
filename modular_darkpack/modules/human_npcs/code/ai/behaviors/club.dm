/datum/bt_node/ai_behavior/dance_at_jukebox
	time_between_perform = 2 SECONDS
	var/search_range = 7

/datum/bt_node/ai_behavior/dance_at_jukebox/perform(seconds_per_tick, datum/ai_controller/controller)
	var/async_flags = handle_async()
	if(async_flags)
		return async_flags


	var/atom/pawn = controller.pawn
	var/hasjukebox = FALSE
	for(var/obj/machinery/jukebox/jukebox as anything in GLOB.active_jukeboxes)
		if(jukebox.z != pawn.z || abs(jukebox.x - pawn.x) > search_range || abs(jukebox.y - pawn.y) > search_range)
			continue
		if(!jukebox.music_player?.active_song_sound)
			continue
		hasjukebox = TRUE
		break

	if(!hasjukebox)
		return AI_BEHAVIOR_DELAY | AI_BEHAVIOR_FAILED

	return start_async()


/datum/bt_node/ai_behavior/dance_at_jukebox/perform_async(datum/ai_controller/controller)
	if(prob(50))
		dancefirst(controller.pawn)
	else
		dancesecond(controller.pawn)

	finish_async(AI_BEHAVIOR_SUCCEEDED)


/proc/dancefirst(mob/living/affected_mob)
	if(HAS_TRAIT_FROM(affected_mob, TRAIT_NO_TRANSFORM, REF(affected_mob)))
		return
	ADD_TRAIT(affected_mob, TRAIT_NO_TRANSFORM, REF(affected_mob))
	var/matrix/initial_matrix = matrix(affected_mob.transform)
	for (var/i in 1 to 75)
		if (!affected_mob)
			return
		switch(i)
			if (1 to 15)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(0,1)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (16 to 30)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(1,-1)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (31 to 45)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(-1,-1)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (46 to 60)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(-1,1)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (61 to 75)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(1,0)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
		affected_mob.setDir(turn(affected_mob.dir, 90))
		switch (affected_mob.dir)
			if (NORTH)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(0,3)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (SOUTH)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(0,-3)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (EAST)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(3,0)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (WEST)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(-3,0)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
		sleep(0.1 SECONDS)
	animate(affected_mob, transform = null, 0.1 SECONDS, loop = 0)
	REMOVE_TRAIT(affected_mob, TRAIT_NO_TRANSFORM, REF(affected_mob))

/proc/dancesecond(mob/living/affected_mob)
	if(HAS_TRAIT_FROM(affected_mob, TRAIT_NO_TRANSFORM, REF(affected_mob)))
		return
	ADD_TRAIT(affected_mob, TRAIT_NO_TRANSFORM, REF(affected_mob))
	animate(affected_mob, transform = matrix(180, MATRIX_ROTATE), 0.1 SECONDS, loop = 0)
	var/matrix/initial_matrix = matrix(affected_mob.transform)
	for (var/i in 1 to 60)
		if (!affected_mob)
			return
		if (i<31)
			initial_matrix = matrix(affected_mob.transform)
			initial_matrix.Translate(0,1)
			animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
		if (i>30)
			initial_matrix = matrix(affected_mob.transform)
			initial_matrix.Translate(0,-1)
			animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
		affected_mob.setDir(turn(affected_mob.dir, 90))
		switch (affected_mob.dir)
			if (NORTH)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(0,3)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (SOUTH)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(0,-3)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (EAST)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(3,0)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
			if (WEST)
				initial_matrix = matrix(affected_mob.transform)
				initial_matrix.Translate(-3,0)
				animate(affected_mob, transform = initial_matrix, 0.1 SECONDS, loop = 0)
		sleep(0.1 SECONDS)
	animate(affected_mob, transform = null, 0.1 SECONDS, loop = 0)
	REMOVE_TRAIT(affected_mob, TRAIT_NO_TRANSFORM, REF(affected_mob))
