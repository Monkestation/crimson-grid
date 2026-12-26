/datum/crafting_recipe/shutters
	name = "Shutters"
	reqs = list(
		/obj/item/stack/sheet/iron = 50,//Crimson Edit Changes plasteel cost to iron to make it actually craftable
		/obj/item/stack/cable_coil = 5,
		/obj/item/electronics/airlock = 1,
	)
	result = /obj/machinery/door/poddoor/shutters/preopen
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_MULTITOOL, TOOL_WIRECUTTER, TOOL_WELDER)
	time = 10 SECONDS
	category = CAT_DOORS
	crafting_flags = CRAFT_CHECK_DENSITY | CRAFT_ONE_PER_TURF | CRAFT_SKIP_MATERIALS_PARITY//CRIMSON EDIT ADDS CRAFT SKIP
	skill_dots_minimum = 4 // DARKPACK EDIT ADD - STORYTELER_STATS

/datum/crafting_recipe/blast_doors
	name = "Blast Door"
	reqs = list(
		/obj/item/stack/sheet/iron = 150,//Crimson Edit Changes plasteel cost to iron to make it actually craftable
		/obj/item/stack/cable_coil = 15,
		/obj/item/electronics/airlock = 1,
	)
	result = /obj/machinery/door/poddoor/preopen
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_MULTITOOL, TOOL_WIRECUTTER, TOOL_WELDER)
	time = 30 SECONDS
	category = CAT_DOORS
	crafting_flags = CRAFT_CHECK_DENSITY | CRAFT_ONE_PER_TURF | CRAFT_SKIP_MATERIALS_PARITY//CRIMSON EDIT ADDS CRAFT SKIP
	skill_dots_minimum = 4 // DARKPACK EDIT ADD - STORYTELER_STATS
