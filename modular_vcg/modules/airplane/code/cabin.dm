/obj/structure/railing/airplane
	name = "seat back"
	desc = "The thin plastic back of the row in front. Climbing over it is ruder than it is hard."
	icon = 'modular_vcg/modules/airplane/icons/airplane_partitions.dmi'
	icon_state = "partition"
	max_integrity = 75
	custom_materials = list(/datum/material/plastic = SHEET_MATERIAL_AMOUNT)
	item_deconstruct = /obj/item/stack/sheet/plastic

/obj/structure/railing/airplane/wood
	name = "cabin divider"
	desc = "A low wood veneer panel that keeps the cheap seats out of sight."
	icon_state = "partition_wood"
	custom_materials = list(/datum/material/wood = SHEET_MATERIAL_AMOUNT)
	item_deconstruct = /obj/item/stack/sheet/mineral/wood

/obj/structure/vampdoor/lavatory
	name = "lavatory door"
	desc = "A folding plastic door with a little sliding sign on it."
	icon = 'modular_vcg/modules/airplane/icons/lavatory_door.dmi'
	icon_state = "lav-1"
	base_icon_state = "lav"
	lockpick_difficulty = 2

/obj/structure/vampdoor/lavatory/examine(mob/user)
	. = ..()
	. += span_notice("The sign reads <b>[locked ? "OCCUPIED" : "VACANT"]</b>.")
	. += span_notice("It can be latched from the inside with <b>Alt-Click</b>.")

/obj/structure/vampdoor/lavatory/click_alt(mob/user)
	if(door_broken || !closed)
		return CLICK_ACTION_BLOCKING
	if(!istype(get_area(user), /area/vtm/interior/airplane/lavatory))
		balloon_alert(user, "latches from the inside!")
		return CLICK_ACTION_BLOCKING
	toggle_lock(user)
	return CLICK_ACTION_SUCCESS

/obj/structure/airplane_screen
	name = "suite screen"
	desc = "A personal entertainment screen. It is showing the flight map, and the flight map is showing a lot of nothing."
	icon = 'modular_darkpack/modules/decor/icons/television.dmi'
	icon_state = "tv_news"
	anchored = TRUE
	density = TRUE
	layer = ABOVE_OBJ_LAYER
	light_range = 1.5
	light_power = 0.6
	light_color = "#6c9cff"

/obj/structure/closet/crate/coffin/cargo
	name = "shipping coffin"
	desc = "A coffin with a freight tag stapled to it. FRAGILE. THIS SIDE UP. DO NOT OPEN BEFORE SUNSET."

/obj/structure/closet/crate/coffin/cargo/PopulateContents()
	if(prob(40))
		new /obj/item/reagent_containers/blood/o_minus(src)
		new /obj/item/reagent_containers/blood/o_minus(src)
	// nobody x-rays a coffin
	if(prob(30))
		var/contraband = pick(/obj/effect/spawner/random/weapon/good_large_melee, /obj/effect/spawner/random/occult/artifact, /obj/item/gun/ballistic/automatic/pistol/darkpack/beretta)
		new contraband(src)

/obj/structure/vampdoor/reinf/airplane
	resistance_flags = INDESTRUCTIBLE | LAVA_PROOF | FIRE_PROOF | UNACIDABLE | ACID_PROOF | FREEZE_PROOF
	// above 10 so mist form can't drift through either
	lockpick_difficulty = 11
	/// Told to anyone who tries to force it
	var/tamper_message = "It won't budge."

/obj/structure/vampdoor/reinf/airplane/try_lockpick(mob/living/user, obj/item/tool)
	to_chat(user, span_warning(tamper_message))
	return FALSE

/obj/structure/vampdoor/reinf/airplane/attack_hand_secondary(mob/user, list/modifiers)
	var/mob/living/living_user = user
	if(istype(living_user) && living_user.combat_mode && !door_broken)
		to_chat(user, span_warning(tamper_message))
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
	return ..()

/obj/structure/vampdoor/reinf/airplane/break_door(mob/living/user)
	if(user)
		to_chat(user, span_warning(tamper_message))

/obj/structure/vampdoor/reinf/airplane/on_magic_unlock(datum/source, datum/action/cooldown/spell/aoe/knock/spell, atom/caster)
	return

/obj/structure/vampdoor/reinf/airplane/cockpit
	name = "cockpit door"
	desc = "A bulletproof door with a peephole. Nobody gets in without the pilots' say so."
	locked = TRUE
	lock_id = "airplane_cockpit"
	tamper_message = "The cockpit door is built to keep everyone out. It doesn't even rattle."

/obj/structure/vampdoor/reinf/airplane/cockpit/examine(mob/user)
	. = ..()
	. += span_notice("It can be bolted from the inside with <b>Alt-Click</b>.")

/obj/structure/vampdoor/reinf/airplane/cockpit/click_alt(mob/user)
	if(door_broken || !closed)
		return CLICK_ACTION_BLOCKING
	if(!istype(get_area(user), /area/vtm/interior/airplane/cockpit))
		balloon_alert(user, "bolts from the inside!")
		return CLICK_ACTION_BLOCKING
	toggle_lock(user)
	return CLICK_ACTION_SUCCESS

/obj/structure/vampdoor/reinf/airplane/exit
	name = "cabin door"
	desc = "Armed and cross-checked. Opening it at this altitude would be the last thing anyone did."
	icon = 'modular_vcg/modules/airplane/icons/exit_door.dmi'
	icon_state = "exit-1"
	base_icon_state = "exit"
	locked = TRUE
	lock_id = "airplane_exit"
	tamper_message = "The cabin pressure holds it shut. It won't open until the plane is on the ground."

/obj/structure/vampdoor/reinf/airplane/firearms
	name = "firearms cage"
	desc = "A steel mesh door with a TSA padlock. Declared weapons ride back here, away from everybody else's bags."
	locked = TRUE
	lock_id = "airplane_firearms"
	tamper_message = "The padlock is the size of your fist and the mesh doesn't give at all."

/obj/item/vamp/keys/airplane_pilot
	name = "pilot's keys"
	desc = "Keys to the cockpit, the cabin doors and the firearms cage, on a TransAm Air lanyard."
	accesslocks = list("airplane_cockpit", "airplane_exit", "airplane_firearms")

/obj/item/vamp/keys/airplane_cargo
	name = "cargo keys"
	desc = "The padlock key for the firearms cage in the hold."
	accesslocks = list("airplane_firearms")
