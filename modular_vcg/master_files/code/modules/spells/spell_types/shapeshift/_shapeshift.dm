/datum/action/cooldown/spell/shapeshift/do_shapeshift(mob/living/caster)
	. = ..()
	if(.)
		play_shift_effect(.)

/datum/action/cooldown/spell/shapeshift/do_unshapeshift(mob/living/caster)
	. = ..()
	if(.)
		play_shift_effect(.)

/datum/action/cooldown/spell/shapeshift/proc/play_shift_effect(mob/living/shape)
	playsound(shape, 'modular_darkpack/modules/werewolf_the_apocalypse/sounds/speedtrans.ogg', vol = 50, vary = FALSE, extrarange = SHORT_RANGE_SOUND_EXTRARANGE)
	// this needs to be vis_contents bullshit or transforming back doesn't animate. i hate byond
	var/obj/effect/temp_visual/decoy/flash = new(null, shape)
	flash.transform = matrix(1.1, 0, 0, 0, 1.1, 0)
	flash.pixel_x = 0
	flash.pixel_y = 0
	flash.pixel_w = 0
	flash.pixel_z = 0
	flash.color = "#000000"
	flash.vis_flags = VIS_INHERIT_DIR | VIS_INHERIT_LAYER | VIS_INHERIT_PLANE
	shape.vis_contents += flash
	animate(flash, transform = matrix(), color = null, time = 1 SECONDS)
	QDEL_IN(flash, 1 SECONDS)
