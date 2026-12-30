/obj/structure/retail/triad
	desc = "Im in a very Chinese Time in my Life"
	owner_needed = FALSE
	products_list = list(
	new /datum/data/vending_product("smuggled demoltion charges", /obj/item/grenade/c4, 800),
	new /datum/data/vending_product("Reliable Trustworthy Type-74", /obj/item/gun/ballistic/automatic/darkpack/ak74, 1800),
	new /datum/data/vending_product("Type-74 Magazine Very Cheap", /obj/item/ammo_box/magazine/darkpack545, 100),
	new /datum/data/vending_product("12 Gauge Slug", /obj/item/ammo_box/darkpack/c12g, 400),
	new /datum/data/vending_product("Traditional Brock with Switch", /obj/item/gun/ballistic/automatic/pistol/darkpack/glock19, 600),
	new /datum/data/vending_product("Brock Magazine", /obj/item/ammo_box/magazine/glock9mm, 100),
	new /datum/data/vending_product("Herbal Powder Dispenser", /obj/item/gun/ballistic/automatic/darkpack/uzi, 1000),
	new /datum/data/vending_product("Herbal Powder Magazine", /obj/item/ammo_box/magazine/darkpack9mm, 100),
	new /datum/data/vending_product("Traditional Ming-dynasty Kevlar Jacket", /obj/item/clothing/suit/vampire/trench/alt/armored, 1500),
	new /datum/data/vending_product("Detonator", /obj/item/assembly/signaler, 50),
	new /datum/data/vending_product("Proximity Sensor", /obj/item/assembly/prox_sensor, 50),
	new /datum/data/vending_product("Great Leap Forward Shotgun", /obj/item/gun/ballistic/shotgun/vamp_remington, 1500),
	new /datum/data/vending_product("Ninja Bomb Very Effective", /obj/item/grenade/smokebomb, 200),
	new /datum/data/vending_product("12 Gauge Firework Round", /obj/item/ammo_box/darkpack/c12g/buck/incendiary, 3000),
	new /datum/data/vending_product("Blue Herbal Powder", /obj/item/reagent_containers/cup/glass/baggie/meth, 400),
	new /datum/data/vending_product("White Herbal Powder", /obj/item/reagent_containers/cup/glass/baggie/meth/cocaine, 400),
	new /datum/data/vending_product("45ACP White Powder", /obj/item/ammo_box/darkpack/c45acp/wp, 1500),
	new /datum/data/vending_product("Sun Light 44", /obj/item/ammo_box/darkpack/c44/wp, 1500),
	new /datum/data/vending_product("50Ae White Powder", /obj/item/ammo_box/darkpack/c50ae/wp, 2000),
	new /datum/data/vending_product("Fire Ball 75",/obj/item/ammo_box/darkpack/c75/phosphorus,4500),
	new /datum/data/vending_product("Type 74 Boiled Round", /obj/item/ammo_box/darkpack/c545/incendiary, 2000),
	new /datum/data/vending_product("Traditional Tokarev as seen in John Woo Movies", /obj/item/gun/ballistic/automatic/pistol/darkpack/m1911, 100),
	new /datum/data/vending_product("Long Ranged Broomhandle", /obj/item/gun/ballistic/rifle/darkpack/broomhandle, 200),
	new /datum/data/vending_product("tokerev pistal magazien", /obj/item/ammo_box/magazine/darkpack45acp, 50),
	new /datum/data/vending_product("other gun from John Woo movie film", /obj/item/gun/ballistic/automatic/darkpack/mp5, 800),
	new /datum/data/vending_product("John Woo movie film gun ammo magazine", /obj/item/ammo_box/magazine/darkpack9mp5, 100),
	new /datum/data/vending_product("Gun of Great power many dead", /obj/item/gun/ballistic/automatic/darkpack/sniper, 2000),
	new /datum/data/vending_product("Ammo of destruction", /obj/item/ammo_box/darkpack/c50, 500),
	new /datum/data/vending_product("pyrotechnics from John Woo film", 	/obj/item/grenade/flashbang, 300),
	new /datum/data/vending_product("Gun stolen from Govenor", 	/obj/item/gun/ballistic/shotgun/spas12/fullstock, 5000)




	//Incinidary Rounds remove these from warehouse keep 5.56 and 50bmg as the triad does not have them
)

/obj/structure/retail/triad/can_shop(mob/user)
	var/datum/job/vampire/assigned_role = user.mind?.assigned_role
	if(assigned_role && (/datum/job_department/triad in assigned_role.departments_list))
		return TRUE
