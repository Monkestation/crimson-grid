/datum/crafting_recipe/airlockelectronics
	name = "door electronics"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 15,
	/obj/item/stack/sheet/glass = 1)
	result = /obj/item/electronics/airlock
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 4

/datum/crafting_recipe/healthany
	name = "deadmans switch"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 5,
	/obj/item/stack/sheet/glass = 1)
	result = /obj/item/assembly/health
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 2

/datum/crafting_recipe/airlockelectronics
	name = "voice detector"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 5,
	/obj/item/stack/sheet/glass = 1)
	result = /obj/item/assembly/voice
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 2

/datum/crafting_recipe/timer
	name = "timer"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 5,
	/obj/item/stack/sheet/glass = 1)
	result = /obj/item/assembly/timer
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 1

/datum/crafting_recipe/blast_door
	name = "blast door controller"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 50,
	/obj/item/assembly/signaler = 1)
	result = /obj/item/assembly/control/blast_door
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 4

/datum/crafting_recipe/igniter
	name = "igniter"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 5)
	result = /obj/item/assembly/igniter
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 1

/datum/crafting_recipe/prox_sensor
	name = "proximity sensor"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 5,
	/obj/item/stack/sheet/glass = 1)
	result = /obj/item/assembly/prox_sensor
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 3


/datum/crafting_recipe/signaler
	name = "signaling device"
	tool_behaviors = list(TOOL_WELDER, TOOL_SCREWDRIVER)
	time = 10 SECONDS
	reqs = list(
	/obj/item/stack/sheet/iron = 5,
	/obj/item/stack/cable_coil = 5,
	/obj/item/stack/sheet/glass = 1)
	result = /obj/item/assembly/signaler
	category = CAT_EQUIPMENT
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	skill_dots_minimum = 4






