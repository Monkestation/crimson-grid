// Bombs

/datum/crafting_recipe/pipebomb
	name = "Pipe Bomb"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 50 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 10,
	/obj/item/stack/sheet/cloth = 1,
	/obj/item/gas_can = 1,
	/obj/item/soil_sack/rich = 2,
	/obj/item/stack/cable_coil = 15,
	/obj/item/shard = 2)
	result = /obj/item/grenade/pipebomb
	category = CAT_WEAPON_RANGED
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 3



/datum/crafting_recipe/pipebomb_ied
	name = "Improvised Explosive Device"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 50 SECONDS
	reqs = list(
	/obj/item/soil_sack/rich = 1,
	/obj/item/stack/cable_coil = 15,
	/obj/item/smartphone = 1,
	/obj/item/shard = 2,
	/obj/item/grenade/pipebomb = 1)
	result = /obj/item/grenade/c4/pipebomb_ied
	category = CAT_WEAPON_RANGED
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 4
/datum/crafting_recipe/pipe
	name = "a pipe"
	tool_behaviors = list(TOOL_WRENCH)
	result = /obj/item/pipe/quaternary/pipe/crafted
	reqs = list(/obj/item/stack/sheet/iron = 1)
	time = 0.5 SECONDS
	category = CAT_WEAPON_RANGED
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY

// Melee Weapons

/datum/crafting_recipe/torch
	name = "Torch"
	time = 50
	reqs = list(/obj/item/stack/sheet/mineral/wood = 5, /obj/item/stack/sheet/mineral/coal = 1)
	result = /obj/item/flashlight/flare/torch
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	category = CAT_WEAPON_MELEE
	skill_required_for_use = STAT_CRAFTS
	skill_dots_minimum = 2

/datum/crafting_recipe/baseball_bat
	name = "Baseball Bat"
	time = 50
	tool_behaviors = list(TOOL_KNIFE)
	reqs = list(/obj/item/stack/sheet/mineral/wood = 5)
	result = /obj/item/melee/baseball_bat/vamp
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	category = CAT_WEAPON_MELEE
	skill_required_for_use = STAT_CRAFTS
	skill_dots_minimum = 1 // Not hard to make a bat

/datum/crafting_recipe/baseball_bat/spiked
	name = "Nailbat"
	time = 50
	tool_behaviors = list(TOOL_WIRECUTTER)
	reqs = list(/obj/item/stack/rods = 5, /obj/item/melee/baseball_bat/vamp = 1)
	result = /obj/item/melee/baseball_bat/vamp/spiked
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	category = CAT_WEAPON_MELEE
	skill_required_for_use = STAT_CRAFTS
	skill_dots_minimum = 3 // Not hard to make a knif

/datum/crafting_recipe/klaive
	name = "Klaive"
	time = 50 SECONDS
	tool_behaviors = list(TOOL_WIRECUTTER, TOOL_WELDER, TOOL_CROWBAR, TOOL_KNIFE, TOOL_SCREWDRIVER)
	reqs = list(/obj/item/stack/rods = 5, /obj/item/stack/sheet/mineral/silver = 20)
	result = /obj/item/occult_artifact/werewolf/klaive
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	category = CAT_WEAPON_MELEE
	skill_required_for_use = STAT_CRAFTS
	skill_dots_minimum = 4

/datum/crafting_recipe/klaive/is_recipe_available(mob/user)
	. = ..()
	if(!.)
		return FALSE
	if(!get_kinfolk_splat(user))
		return FALSE

/datum/crafting_recipe/klaive/curved
	name = "Curved Klaive"
	result = /obj/item/occult_artifact/werewolf/klaive/karambit

/datum/crafting_recipe/klaive/sword
	name = "sword Klaive"
	reqs = list(/obj/item/stack/rods = 5, /obj/item/stack/sheet/mineral/silver = 50)
	result = /obj/item/occult_artifact/werewolf/klaive/grand
	skill_dots_minimum = 5

/datum/crafting_recipe/klaive/wyrm
	name = "Tainted Klaive"
	result = /obj/item/occult_artifact/werewolf/klaive/bane

/datum/crafting_recipe/klaive/wyrm/is_recipe_available(mob/user)
	. = ..()
	if(!.)
		return FALSE
	if(!HAS_TRAIT(user, TRAIT_WYRMTAINTED))
		return FALSE

