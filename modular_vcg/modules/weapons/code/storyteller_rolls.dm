/obj/projectile
	/// If TRUE, damage to mobs is rolled with dice (10 per success) instead of dealt flat
	var/st_rolls_damage = FALSE
	/// Dice added on top of the projectile's damage, standing in for the Strength that melee rolls get
	var/st_base_dice = 2

/obj/projectile/bullet/darkpack
	st_rolls_damage = TRUE

/obj/projectile/bullet/shotgun_slug/vamp
	st_rolls_damage = TRUE

/obj/projectile/bullet/crossbow_bolt
	st_rolls_damage = TRUE

//A roll per pellet, each with a 1 success floor, would be fucking brutal - Leaving these here for testing purposes
/obj/projectile/bullet/darkpack/rubber
	st_rolls_damage = TRUE

/obj/projectile/bullet/darkpack/incap
	st_rolls_damage = TRUE

/obj/projectile/bullet/darkpack/shotpellet
	st_rolls_damage = TRUE

/obj/projectile/bullet/darkpack/dragonsbreath
	st_rolls_damage = TRUE

/datum/storyteller_roll/attack/firearm
	bumper_text = "attack (firearm)"
	applicable_stats = list(STAT_DEXTERITY, STAT_FIREARMS)

/datum/storyteller_roll/damage/firearm
	bumper_text = "damage (firearm)"
	applicable_stats = list()

/// Returns the damage this hit should deal.
/// just returns the modification to the proj.damage doesn't modify it cause of pierce
/mob/living/proc/roll_projectile_damage(obj/projectile/proj)
	if(!proj.st_rolls_damage || proj.damage < 1 TTRPG_DAMAGE)
		return proj.damage

	var/mob/living/shooter = proj.firer
	if(!isliving(shooter) || HAS_TRAIT(shooter, TRAIT_PERFECT_ATTACKER))
		return proj.damage

	// missed attack roll still does "SOME damage"
	// should be fine (we don't use turrets)
	var/obj/item/weapon = proj.fired_from
	var/difficulty = isitem(weapon) ? weapon.attack_difficulty : null

	if(SSroll.storyteller_roll_datum(shooter, src, /datum/storyteller_roll/attack/firearm, difficulty = difficulty) != ROLL_SUCCESS)
		return 0.5 TTRPG_DAMAGE

	var/dice = FORCE_TO_DICE_POOL(proj.damage) + proj.st_base_dice
	if(prob(LEFTOVER_FORCE_TO_PERCENT(proj.damage)))
		dice++

	var/successes = SSroll.storyteller_roll_datum(shooter, src, /datum/storyteller_roll/damage/firearm, bonus = dice)
	return max(successes TTRPG_DAMAGE, 1 TTRPG_DAMAGE)
