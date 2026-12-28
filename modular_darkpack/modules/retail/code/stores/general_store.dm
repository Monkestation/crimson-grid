/obj/structure/retail/general
	desc = "A general store for general needs."
	products_list = list(
		new /datum/data/vending_product("damp cleaning rag", /obj/item/rag),
		new /datum/data/vending_product("rubber ducky", /obj/item/bikehorn/rubberducky, 10),
		new /datum/data/vending_product("soap", /obj/item/soap, 20),
		new /datum/data/vending_product("deluxe soap", /obj/item/soap/deluxe, 60),
		new /datum/data/vending_product("cassette tapes", /obj/item/tape),
		new /datum/data/vending_product("flashlight", /obj/item/flashlight),
		new /datum/data/vending_product("high powered flashlight", /obj/item/flashlight/seclite, 50),
		new /datum/data/vending_product("lantern", /obj/item/flashlight/lantern, 50),
		new /datum/data/vending_product("cleaning mop", /obj/item/mop),
		new /datum/data/vending_product("cleaning spray", /obj/item/reagent_containers/spray/cleaner, 20),
		new /datum/data/vending_product("chemical sprayer", /obj/item/reagent_containers/spray/chemsprayer, 50),
		new /datum/data/vending_product("plastic bucket", /obj/item/reagent_containers/cup/bucket),
		new /datum/data/vending_product("push broom", /obj/item/pushbroom),
		new /datum/data/vending_product("plastic trash bags", /obj/item/storage/bag/trash),
		new /datum/data/vending_product("light replacer", /obj/item/lightreplacer, 20),
		new /datum/data/vending_product("high capacitylight replacer", /obj/item/lightreplacer/advanced, 50),
		new /datum/data/vending_product("galoshes", /obj/item/clothing/shoes/galoshes, 30),
		new /datum/data/vending_product("janibelt", /obj/item/storage/belt/janitor, 20),
		new /datum/data/vending_product("toner cartridge", /obj/item/toner/large),
		new /datum/data/vending_product("construction hard hat", /obj/item/clothing/head/vampire/hardhat),
		new /datum/data/vending_product("shaving razor", /obj/item/razor),
		new /datum/data/vending_product("tape recorder", /obj/item/taperecorder),
		new /datum/data/vending_product("baseball bat", /obj/item/melee/baseball_bat/vamp),
		new /datum/data/vending_product("prepaid cell phone", /obj/item/smartphone),
		new /datum/data/vending_product("box of light bulbs", /obj/item/storage/box/lights/mixed, 100), // price is different between hardware and general store
// CRIMSON EDIT ADD START - Shop Inventories Additions
		new /datum/data/vending_product("bruise pack", /obj/item/stack/medical/bruise_pack),
		new /datum/data/vending_product("coal", /obj/item/stack/sheet/mineral/coal, 10),
		new /datum/data/vending_product("cloth", /obj/item/stack/sheet/cloth, 5),
		new /datum/data/vending_product("door repair kit", /obj/item/door_repair_kit, 300),
		new /datum/data/vending_product("firecracker", /obj/item/grenade/firecracker, 50),
		new /datum/data/vending_product("wooden plank", /obj/item/stack/sheet/mineral/wood, 10),
		new /datum/data/vending_product("bunch of wooden plank", /obj/item/stack/sheet/mineral/wood/fifty, 450), // CRIMSON EDIT ADD
		new /datum/data/vending_product("iron sheet", /obj/item/stack/sheet/iron, 10),
		new /datum/data/vending_product("bunch of iron sheet", /obj/item/stack/sheet/iron/fifty, 450), // CRIMSON EDIT ADD
		new /datum/data/vending_product("glass sheet", /obj/item/stack/sheet/glass, 10),
		new /datum/data/vending_product("bunch of glass sheet", /obj/item/stack/sheet/glass/fifty, 450), // CRIMSON EDIT ADD
		new /datum/data/vending_product("plastic sheet", /obj/item/stack/sheet/plastic, 10),
		new /datum/data/vending_product("cardboard sheet", /obj/item/stack/sheet/cardboard, 10),
		new /datum/data/vending_product("iron rods", /obj/item/stack/rods/ten, 30),
		new /datum/data/vending_product("cable coil", /obj/item/stack/cable_coil/thirty, 30),
		new /datum/data/vending_product("city-balanced radio", /obj/item/radio, 25),
		new /datum/data/vending_product("sledgehammer", /obj/item/sledgehammer/vamp),
// CRIMSON EDIT ADD END - Shop Inventories Additions
		new /datum/data/vending_product("package wrap", /obj/item/stack/package_wrap, 10),
		new /datum/data/vending_product("pillow", /obj/item/pillow, 10),
		new /datum/data/vending_product("flyswatter", /obj/item/melee/flyswatter, 10)
	)
