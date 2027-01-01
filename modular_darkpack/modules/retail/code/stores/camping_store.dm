/obj/structure/retail/camping
	desc = "A store for camping supplies. Smores not included."
	products_list = list(
		new /datum/data/vending_product("camera film", /obj/item/camera_film),
		new /datum/data/vending_product("hunting knife", /obj/item/knife/vamp/hunting), // CRIMSON EDIT CHANGE - Original: new /datum/data/vending_product("hunting knife", /obj/item/knife/vamp),
		new /datum/data/vending_product("tent stake", /obj/item/vampire_stake),
		new /datum/data/vending_product("shovel", /obj/item/shovel/vamp),
		new /datum/data/vending_product("hunting rifle magazine, 7.62x51",/obj/item/ammo_box/magazine/darkpack556/hunt), // Crimson Grid Edit - Magazine was originally 5.56
		new /datum/data/vending_product("flashlight", /obj/item/flashlight), // CRIMSON EDIT ADD - Shop Inventories Additions
		new /datum/data/vending_product("coal", /obj/item/stack/sheet/mineral/coal, 10), // CRIMSON EDIT ADD - Shop Inventories Additions
		new /datum/data/vending_product("pepperspray", /obj/item/reagent_containers/spray/pepper),
		new /datum/data/vending_product("SNEKTEK Handheld Taser", /obj/item/melee/baton/security/handtaser),
		new /datum/data/vending_product("beretta magazine", /obj/item/ammo_box/magazine/semi9mm),
		new /datum/data/vending_product("binoculars", /obj/item/binoculars),
		new /datum/data/vending_product("camera", /obj/item/camera),
		new /datum/data/vending_product("9mm ammo box", /obj/item/ammo_box/darkpack/c9mm),
		new /datum/data/vending_product("12ga shotgun shells, buckshot", /obj/item/ammo_box/darkpack/c12g/buck),
		new /datum/data/vending_product("machete", /obj/item/claymore/machete),
		new /datum/data/vending_product("hunting shotgun", /obj/item/gun/ballistic/shotgun/vampire),
		new	/datum/data/vending_product("Elite 92G", /obj/item/gun/ballistic/automatic/pistol/darkpack/beretta),
		new /datum/data/vending_product("rescue fireaxe", /obj/item/fireaxe/vamp),
		new /datum/data/vending_product("chainsaw", /obj/item/chainsaw/vamp),
		new /datum/data/vending_product("hunting rifle", /obj/item/gun/ballistic/automatic/darkpack/huntrifle),
		new /datum/data/vending_product("7.52x51 ammo", /obj/item/ammo_box/darkpack/c762x51mm, 1000), // Crimson Grid Replacement - Was 5.56 Ammo Box
		new /datum/data/vending_product("military parka", /obj/item/clothing/suit/vampire/coat/milparka,	90),
		// CRIMSON GRID ADDITION BEGIN - Armory Ammunition Additions
		new /datum/data/vending_product("hunting revolver", /obj/item/gun/ballistic/revolver/darkpack/hunting),
		new /datum/data/vending_product("tradtional hunting rifle", /obj/item/gun/ballistic/rifle/darkpack/bolt_action),
		new /datum/data/vending_product("crossbow", /obj/item/gun/ballistic/shotgun/toy/crossbow/vampire, 1000),
		new /datum/data/vending_product("Bodkin bolts", /obj/item/ammo_box/darkpack/arrows/bodkin, 800),
		new /datum/data/vending_product("Broadhead bolts", /obj/item/ammo_box/darkpack/arrows/broadhead, 800),
		new /datum/data/vending_product("Blazing bolts", /obj/item/ammo_box/darkpack/arrows/flaming, 2500),
		// CRIMSON GRID ADDITION END - Armory Ammunition Additions
		new /datum/data/vending_product("ice hiking boots", /obj/item/clothing/shoes/winterboots/ice_boots, 100),
		// CRIMSON GRID ADDITION BEGIN - Misc additions
		new /datum/data/vending_product("flare",/obj/item/flashlight/flare, 50), //maybe make it cheaper
		new /datum/data/vending_product("matchbox",/obj/item/storage/box/matches, 5),
		new /datum/data/vending_product("coal", /obj/item/stack/sheet/mineral/coal, 10),
		new /datum/data/vending_product("wooden plank", /obj/item/stack/sheet/mineral/wood, 10),
//glowsticks
		new /datum/data/vending_product("glowstick", /obj/item/flashlight/glowstick, 10),
		new /datum/data/vending_product("red glowstick", /obj/item/flashlight/glowstick/red, 10),
		new /datum/data/vending_product("blue glowstick", /obj/item/flashlight/glowstick/blue, 10),
		new /datum/data/vending_product("cyan glowstick", /obj/item/flashlight/glowstick/cyan, 10),
		new /datum/data/vending_product("orange glowstick", /obj/item/flashlight/glowstick/orange, 10),
		new /datum/data/vending_product("yellow glowstick", /obj/item/flashlight/glowstick/yellow,, 10),
		new /datum/data/vending_product("pink glowstick", /obj/item/flashlight/glowstick/pink, 10),
		new /datum/data/vending_product("bear trap", /obj/item/restraints/legcuffs/beartrap, 100),
		// CRIMSON GRID ADDITION END - Misc additions
	)
	product_types = list(
		/obj/item/fishing_rod,
		/obj/item/fishing_rod/telescopic,
		/obj/item/bait_can/worm,
		/obj/item/bait_can/super_baits,
		/obj/item/storage/toolbox/fishing,
		/obj/item/storage/box/fishing_lures,
		/obj/item/storage/box/fishing_hooks,
		/obj/item/storage/box/fishing_lines,
		/obj/item/storage/bag/fishing,
		/obj/item/fishing_line/auto_reel
	)
