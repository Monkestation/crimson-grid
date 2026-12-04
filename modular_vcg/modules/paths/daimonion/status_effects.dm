#define STAMINA_LOSS_PER_TICK 15 // 150 Total // CRIMSON GRID ADD: RE-BAAL-ANCE

/datum/status_effect/daimonion_dread
	id = "daimonion_dread"
	status_type = STATUS_EFFECT_REFRESH
	duration = 10 SECONDS // CRIMSON GRID ADD: RE-BAAL-ANCE
	alert_type = /atom/movable/screen/alert/status_effect/daimonion_dread

/datum/status_effect/daimonion_dread/tick(seconds_between_ticks)
	. = ..()
	owner.do_jitter_animation(1 SECONDS)
	owner.adjust_stamina_loss(STAMINA_LOSS_PER_TICK, TRUE)

/atom/movable/screen/alert/status_effect/daimonion_dread
	name = "Unnatural Tremors"
	desc = "Even after it passed you still find yourself shaking!"
	icon_state = "hypnosis"

#undef STAMINA_LOSS_PER_TICK
