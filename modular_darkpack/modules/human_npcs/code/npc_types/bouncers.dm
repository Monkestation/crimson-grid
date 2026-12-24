/mob/living/carbon/human/npc/bouncer
	abstract_type = /mob/living/carbon/human/npc/bouncer
	standing_still = TRUE

	supernatural_knower = TRUE

	var/protected_zone_id

/mob/living/carbon/human/npc/bouncer/Initialize(mapload)
	. = ..()
	st_set_stat(STAT_FIREARMS, rand(1, 3))
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_AGGRESSION, 50)
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY, rand(0, 50)) // Most of them are a bit of a sketchy hire
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_CONFIDENCE, 75)

	var/datum/vip_barrier_perm/linked_perm = SSbouncer_barriers.vip_barrier_perms?[protected_zone_id]
	linked_perm?.add_bouncer(src)

/mob/living/carbon/human/npc/bouncer/revive(full_heal_flags, excess_healing, force_grab_ghost)
	. = ..()
	if(.)
		var/datum/vip_barrier_perm/linked_perm = SSbouncer_barriers.vip_barrier_perms?[protected_zone_id]
		linked_perm?.add_bouncer(src)

/mob/living/carbon/human/npc/bouncer/on_incapacitated_trait_gain(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/on_incapacitated_trait_loss(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/on_knockedout_trait_gain(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/on_immobilized_trait_gain(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/on_restrained_trait_gain(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/on_knockedout_trait_loss(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/on_immobilized_trait_loss(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/on_restrained_trait_loss(datum/source)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/set_stat(new_stat)
	. = ..()
	refresh_guarding_state()

/mob/living/carbon/human/npc/bouncer/proc/refresh_guarding_state()
	if(!istype(ai_controller))
		return
	if(!ai_controller.blackboard_key_exists(BB_BOUNCER_LINKED_PERMS))
		return
	var/datum/vip_barrier_perm/linked_perm = ai_controller.blackboard[BB_BOUNCER_LINKED_PERMS]
	if(!linked_perm)
		return

	if (HAS_TRAIT(src, TRAIT_INCAPACITATED) || HAS_TRAIT(src, TRAIT_RESTRAINED) || HAS_TRAIT(src, TRAIT_KNOCKEDOUT) || HAS_TRAIT(src, TRAIT_IMMOBILIZED))
		ai_controller.set_blackboard_key(BB_BOUNCER_IS_GUARDING, FALSE)
	else
		ai_controller.set_blackboard_key(BB_BOUNCER_IS_GUARDING, TRUE)
	linked_perm.check_barrier_guarded()

/mob/living/carbon/human/npc/bouncer/examine(mob/user)
	. = ..()

	if(!ai_controller?.blackboard_key_exists(BB_BOUNCER_LINKED_PERMS))
		return .
	var/datum/vip_barrier_perm/linked_perm = ai_controller.blackboard[BB_BOUNCER_LINKED_PERMS]
	if(!linked_perm)
		return .

	if(in_range(src, user))
		var/list/interact_options = list(
			"Persuade for Entry" = image(icon = 'icons/obj/toys/dice.dmi', icon_state = "d10"),
			"Intimidate for Entry" = image(icon = 'icons/obj/toys/dice.dmi', icon_state = "d10")
		)

		var/obj/item/held_item = user.get_active_held_item()
		if(held_item && istype(held_item, /obj/item/card/police))
			interact_options["Show Badge"] = image(icon = held_item.icon, icon_state = held_item.icon_state)
		var/picked_option = show_radial_menu(user, src, interact_options, radius = 38, require_near = TRUE)
		switch(picked_option)
			if("Persuade for Entry")
				to_chat(user, span_notice("You try to talk your way through."))
				linked_perm.notify_barrier_social_bypass(user, src, FALSE, STAT_EMPATHY)
			if("Intimidate for Entry")
				to_chat(user, span_notice("You try to talk your way through."))
				linked_perm.notify_barrier_social_bypass(user, src, FALSE, STAT_INTIMIDATION)
			if("Show Badge")
				to_chat(user, span_notice("You flash your [held_item] as you try to talk your way through."))
				linked_perm.notify_barrier_social_bypass(user, src, TRUE)


/mob/living/carbon/human/npc/bouncer/endron
	socialrole_type = /datum/socialrole/bouncer/endron

/mob/living/carbon/human/npc/bouncer/endron/lab
	socialrole_type = /datum/socialrole/bouncer/endron/lab

/mob/living/carbon/human/npc/bouncer/endron/exec
	socialrole_type = /datum/socialrole/bouncer/endron/exec


/mob/living/carbon/human/npc/bouncer/elysium
	socialrole_type = /datum/socialrole/bouncer/elysium
	protected_zone_id = "elysium"

/mob/living/carbon/human/npc/bouncer/elysium/elysium_2
	protected_zone_id = "elysium_2"

/mob/living/carbon/human/npc/bouncer/elysium/stripclub
	protected_zone_id = "elysium_strip"

/mob/living/carbon/human/npc/bouncer/elysium/theatre
	protected_zone_id = "elysium_theatre"

/mob/living/carbon/human/npc/bouncer/elysium/theatre_backdoor
	protected_zone_id = "theatre_backdoor"


/mob/living/carbon/human/npc/bouncer/giovanni
	socialrole_type = /datum/socialrole/bouncer/giovanni
	protected_zone_id = "giovanni"
