// Crimson Grid: File for our personal VIP barriers.
// This is my attempt at making our life easier by having all of this properly modularized
// And in a single place with easy instructions on how to reproduce it


// ============================= OLD CLAN TZIMISCE MANOR BARRIER ============================= || CG ADDITION - START

/obj/effect/vip_barrier/voivodate // This is the Check point itself. Includes the difficulty to pass it and the zone it reprsents
	name = "Manor Checkpoint"
	desc = "This is not the soup kitchen. Please vacate the premisses."
	protected_zone_id = "voivodate"
	social_roll_difficulty = 8

/obj/effect/vip_barrier/voivodate/check_entry_permission_custom(mob/living/carbon/human/entering_mob) // This is the check for the department_bitflag. It requires a entire faction to exist to work.
	if(entering_mob.mind && entering_mob.mind.assigned_role && (entering_mob.mind.assigned_role.departments_bitflags & DEPARTMENT_BITFLAG_MANOR))
		return TRUE
	return FALSE

/mob/living/carbon/human/npc/bouncer/voivodate // This is the bouncer itself, the place where it derives its gear from, and the zone it protects respectively.
	our_role = /datum/socialrole/bouncer/voivodate
	protected_zone_id = "voivodate"

/datum/socialrole/bouncer/voivodate // This is the actual gear they use. Gods i had fun choosing this.
	bouncer_weapon_type = /obj/item/gun/ballistic/automatic/darkpack/huntrifle
	bouncer_backup_weapon_type = /obj/item/melee/sabre/rapier
	shoes = list(/obj/item/clothing/shoes/vampire/jackboots)
	uniforms = list(/obj/item/clothing/under/vampire/clerk)
	pockets = list(/obj/item/vamp/keys/npc, /obj/item/stack/dollar/rand)
	gloves = list(/obj/item/clothing/gloves/vampire/work)
	suits = list(/obj/item/clothing/suit/vampire/vest)
	glasses = list(/obj/item/clothing/glasses/vampire/blue)
	hats = list(/obj/item/clothing/head/voivodate_beret)
	neck = list(/obj/item/clothing/neck/robe_cape/voivodate_cape)

// ============================= OLD CLAN TZIMISCE MANOR BARRIER ============================= || CG ADDITION - END
