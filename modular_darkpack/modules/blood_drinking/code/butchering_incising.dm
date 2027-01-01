/datum/component/butchering/proc/start_body_slice(obj/item/source, mob/living/carbon/human/victim, mob/living/user)
	var/obj/item/bodypart/limb = victim.get_bodypart(deprecise_zone(user.zone_selected))
	var/target_zone = user.zone_selected
	var/zone_name = parse_zone(deprecise_zone(target_zone))
	if (!limb)
		to_chat(user, span_warning("[victim] doesn't have a [parse_zone(deprecise_zone(target_zone))]!"))
		return

	if (DOING_INTERACTION_WITH_TARGET(user, victim))
		to_chat(user, span_warning("You're already interacting with [victim]!"))
		return

	if(user != victim)
		user.visible_message(span_danger("[user] is cutting [victim]'s [zone_name]!"), \
					span_danger("You start slicing [victim]'s [zone_name]!"), \
					span_hear("You hear a cutting noise!"), ignored_mobs = victim)
		victim.show_message(span_userdanger("Your [zone_name] is being cut by [user]!"), MSG_VISUAL, \
					span_userdanger("Something is cutting into your [zone_name]!"), NONE)
		log_combat(user, victim, "attempted to cut [zone_name]", source)
	else
		user.visible_message(span_danger("[user] is cutting [victim.p_their()] own [zone_name] open!"), \
					span_userdanger("You start cutting your [zone_name] open!"), \
					span_hear("You hear a cutting noise!"), ignored_mobs = victim)
		log_combat(user, victim, "attempted to cut [zone_name]", source)

	if (!do_after(user, clamp(500 / source.force, 30, 100), victim) && victim.Adjacent(source))
		return

	if(user != victim)
		victim.visible_message(span_danger("[user] cuts [victim]'s [zone_name] open!"), \
					span_userdanger("[user] cuts your [zone_name] open!"))
	else
		victim.visible_message(span_danger("[user] cuts [victim.p_their()] own [zone_name] open!"), \
					span_userdanger("You cut your [zone_name] open!"))

	victim.apply_damage(source.force/2, BRUTE, target_zone, wound_bonus=CANT_WOUND) // easy tiger, we'll get to that in a sec
	var/obj/item/bodypart/target_part = victim.get_bodypart(target_zone)
	victim.cause_wound_of_type_and_severity(WOUND_SLASH, target_part, WOUND_SEVERITY_MODERATE)
