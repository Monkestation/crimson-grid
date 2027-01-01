/obj/structure/retail/gun_store
	desc = "Boom! Booom!! BOOOOOOM!!!!"
	products_list = list(
		new /datum/data/vending_product("magnum revolver", /obj/item/gun/ballistic/revolver/darkpack/magnum, 200),
		new /datum/data/vending_product("Colt M1911", /obj/item/gun/ballistic/automatic/pistol/darkpack/m1911, 250),
		new /datum/data/vending_product("Elite 92G", /obj/item/gun/ballistic/automatic/pistol/darkpack/beretta, 500),
		new /datum/data/vending_product("desert eagle", /obj/item/gun/ballistic/automatic/pistol/darkpack/deagle, 600),
		new /datum/data/vending_product("lever action rifle", /obj/item/gun/ballistic/rifle/darkpack/lever, 1600),
		new /datum/data/vending_product("civilian car-15", /obj/item/gun/ballistic/automatic/darkpack/ar15/civ, 2000), // CRIMSON EDIT CHANGE - Original: new /datum/data/vending_product("hunting rifle", /obj/item/gun/ballistic/automatic/darkpack/huntrifle, 2000),
		new	/datum/data/vending_product("5.45 ammo", /obj/item/ammo_box/darkpack/c545, 1000),
		new	/datum/data/vending_product(".45 ammo", /obj/item/ammo_box/darkpack/c45acp, 700),
		new /datum/data/vending_product("9mm ammo", /obj/item/ammo_box/darkpack/c9mm, 600),
		new /datum/data/vending_product(".44 ammo", /obj/item/ammo_box/darkpack/c44, 800),
		new /datum/data/vending_product("5.56 ammo", /obj/item/ammo_box/darkpack/c556, 2000),
		new /datum/data/vending_product("7.52x51 ammo", /obj/item/ammo_box/darkpack/c762x51mm, 1500), // Crimson Grid Additon
		new /datum/data/vending_product("shotgun", /obj/item/gun/ballistic/shotgun/vampire, 900),
		new /datum/data/vending_product("double barrel shotgun", /obj/item/gun/ballistic/shotgun/vampire/doublebarrel, 1100),
		new /datum/data/vending_product("Govenator 12 Short", /obj/item/gun/ballistic/shotgun/spas12, 3000),//Crimson Grid ADDS SPAS 12
		new /datum/data/vending_product("12ga shotgun shells, buckshot", /obj/item/ammo_box/darkpack/c12g/buck, 400),
		new /datum/data/vending_product("desert eagle magazine", /obj/item/ammo_box/magazine/m44, 100),
		new /datum/data/vending_product("CAR-15 magazine, 20 rounds", /obj/item/ammo_box/magazine/darkpack556/civ, 200), // CRIMSON EDIT CHANGE - Original: new /datum/data/vending_product("hunting rifle magazine, 7.62x51", /obj/item/ammo_box/magazine/darkpack556/hunt, 200),
		new /datum/data/vending_product("9mm pistol magazine, 18 rounds", /obj/item/ammo_box/magazine/semi9mm, 100),
		new /datum/data/vending_product("Colt M1911 magazine", /obj/item/ammo_box/magazine/darkpack45acp, 50),
		new /datum/data/vending_product("knife", /obj/item/knife/vamp, 100),
		new /datum/data/vending_product("baseball bat", /obj/item/melee/baseball_bat/vamp),
		new /datum/data/vending_product("real katana", /obj/item/katana/vamp, 1500),
		new /datum/data/vending_product("machete", /obj/item/claymore/machete, 500),
		new /datum/data/vending_product("taser", /obj/item/melee/baton/security/handtaser, 250),
		new /datum/data/vending_product("pepperspray", /obj/item/reagent_containers/spray/pepper, 200),
		new /datum/data/vending_product("holster", /obj/item/storage/belt/holster/detective/darkpack, 100), // CRIMSON EDIT ADD - Shop Inventories Additions
		new /datum/data/vending_product("gun holster", /obj/item/storage/belt/holster, 100),
		new /datum/data/vending_product("security webbing", /obj/item/storage/belt/security/webbing, 100),
		new /datum/data/vending_product("surplus helmet", /obj/item/clothing/head/vampire/cervelliere, 50), // Crimson Grid Addition - Madman's Getup
		// CRIMSON GRID ADDITION BEGIN - Armory Ammunition Additions
		new /datum/data/vending_product("9mm +P ammo", /obj/item/ammo_box/darkpack/c9mm/plus, 800),
		new /datum/data/vending_product("9mm AP ammo", /obj/item/ammo_box/darkpack/c9mm/ap, 1000),
		new /datum/data/vending_product("9mm HP ammo", /obj/item/ammo_box/darkpack/c9mm/hp, 800),
		new /datum/data/vending_product(".45 ACP +P ammo", /obj/item/ammo_box/darkpack/c45acp/plus, 900),
		new /datum/data/vending_product(".45 ACP AP ammo", /obj/item/ammo_box/darkpack/c45acp/ap, 1000),
		new /datum/data/vending_product(".45 ACP HP ammo", /obj/item/ammo_box/darkpack/c45acp/hp, 900),
		new /datum/data/vending_product("5.56mm HP ammo", /obj/item/ammo_box/darkpack/c556/hp, 2000),
		new /datum/data/vending_product("5.56mm AP ammo", /obj/item/ammo_box/darkpack/c556/ap, 2500),
		new /datum/data/vending_product("5.45mm HP ammo", /obj/item/ammo_box/darkpack/c545/hp, 2000),
		new /datum/data/vending_product("5.45mm AP ammo", /obj/item/ammo_box/darkpack/c545/ap, 2500),
		new /datum/data/vending_product(".44 Magnum HP ammo", /obj/item/ammo_box/darkpack/c44/hp, 1000),
		new /datum/data/vending_product("7.62x51mm HP ammo", /obj/item/ammo_box/darkpack/c762x51mm/hp, 2000),
		new /datum/data/vending_product("7.62x51mm AP ammo", /obj/item/ammo_box/darkpack/c762x51mm/ap, 2500),
		new /datum/data/vending_product("12 gauge HP slugs", /obj/item/ammo_box/darkpack/c12g/hp, 800),
		new /datum/data/vending_product("12 gauge AP slugs", /obj/item/ammo_box/darkpack/c12g/ap, 800),
		new /datum/data/vending_product("12 gauge slugs", /obj/item/ammo_box/darkpack/c12g, 400),
		new /datum/data/vending_product("Firing Pin", /obj/item/firing_pin, 100)
		// CRIMSON GRID ADDITION END - Armory Ammunition Additions
	)
