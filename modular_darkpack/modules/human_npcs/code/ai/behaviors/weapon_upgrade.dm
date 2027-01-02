/datum/target_source/human_weapon_upgrade

/datum/target_source/human_weapon_upgrade/collect_candidates(mob/living/pawn, datum/ai_controller/controller, range)
	var/list/candidates = list()
	for(var/obj/item/ground_item in oview(range, pawn))
		candidates += ground_item

	for(var/obj/item/worn_item in pawn.get_equipped_items(INCLUDE_POCKETS))
		candidates |= worn_item
		if(istype(worn_item, /obj/item/storage/backpack))
			for(var/obj/item/backpack_content in worn_item.contents)
				candidates |= backpack_content

	var/offhand = pawn.get_inactive_held_item()
	if(offhand)
		candidates += offhand

	return candidates

/datum/targeting_strategy/human_weapon_upgrade

/datum/targeting_strategy/human_weapon_upgrade/is_valid_target(mob/living/living_mob, atom/target, vision_range, datum/ai_controller/controller = null)
	. = ..()
	if(!.)
		return FALSE
	var/obj/item/candidate = target
	if(candidate.anchored || controller.blackboard[BB_ITEMS_BLACKLISTED][candidate])
		return FALSE
	if(!isturf(candidate.loc) && !living_mob.contains(candidate))
		return FALSE

	if(isgun(candidate))
		var/obj/item/gun/gun = candidate
		if(living_mob.is_holding(gun) || !gun.npc_has_ammo(living_mob))
			return FALSE
		if(living_mob.st_get_stat(STAT_FIREARMS) > 0)
			return TRUE
	return candidate.force >= 3

/obj/item/gun/proc/npc_has_ammo(mob/living/user)
	return can_shoot()

/obj/item/gun/ballistic/npc_has_ammo(mob/living/user)
	return can_shoot() || magazine?.ammo_count(FALSE) || find_npc_ammo(user)


/datum/bt_node/ai_behavior/acquire_target/update_interaction_target/human_find_weapon
	target_source = /datum/target_source/human_weapon_upgrade
	targeting_strategy = /datum/targeting_strategy/human_weapon_upgrade
	ignore_list_key = BB_TEMPORARY_IGNORE_LIST

/datum/bt_node/ai_behavior/acquire_target/update_interaction_target/human_find_weapon/can_search(datum/ai_controller/controller)
	var/mob/living/living_pawn = controller.pawn
	if(!living_pawn.is_holding_items())
		controller.set_blackboard_key(BB_BEST_WEAPON_STATS, 0)
	else if(living_pawn.st_get_stat(STAT_FIREARMS) > 0)
		for(var/obj/item/gun/held_gun in living_pawn.get_hand_slots())
			if(held_gun.npc_has_ammo(living_pawn))
				controller.clear_blackboard_key(target_key)
				return FALSE
	return ..()

/// Prefer a ready gun over one that still needs chambering or reloading.
/datum/bt_node/ai_behavior/acquire_target/update_interaction_target/human_find_weapon/pick_final_target(datum/ai_controller/controller, list/filtered_targets, datum/target_priority_strategy/priority_strategy, atom/current_target)
	var/mob/living/living_pawn = controller.pawn

	if(living_pawn.st_get_stat(STAT_FIREARMS) > 0)
		var/obj/item/gun/reloadable
		for(var/obj/item/gun/gun in filtered_targets)
			if(gun.can_shoot())
				return gun
			reloadable ||= gun
		if(reloadable)
			return reloadable

	var/top_force = living_pawn.rough_combat_value()
	for(var/obj/item/held as anything in living_pawn.get_held_items())
		if(controller.blackboard[BB_ITEMS_BLACKLISTED][held])
			continue
		top_force = max(top_force, held.rough_combat_value(living_pawn))

	var/obj/item/best
	for(var/obj/item/candidate as anything in filtered_targets)
		var/candidate_force = candidate.rough_combat_value(living_pawn)
		if(candidate_force <= top_force)
			continue
		best = candidate
		top_force = candidate_force
	return best


/mob/living/proc/rough_combat_value()
	return st_get_stats(list(STAT_DEXTERITY, STAT_BRAWL, STAT_STRENGTH))

/obj/item/proc/rough_combat_value(mob/living/user)
	. = 0

	. -= (attack_difficulty - 6)

	. += FORCE_TO_DICE_POOL(force)

	if(damtype == AGGRAVATED)
		. += 2

	if(user)
		. += user.st_get_stats(list(st_attack_ability, st_attack_attribute, st_damage_stat))
