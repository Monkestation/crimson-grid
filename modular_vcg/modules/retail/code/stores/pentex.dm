/obj/structure/retail/pentex
	desc = "Making the Earth more green."
	owner_needed = FALSE
	products_list = list(
	new /datum/data/vending_product("worm sprinkles", /obj/item/reagent_containers/cup/bottle/wyrmtaint, 25),
	new /datum/data/vending_product("magaloft", /obj/item/reagent_containers/cup/bottle/magaloft, 30),
	new /datum/data/vending_product("magafinil", /obj/item/reagent_containers/cup/bottle/magafinil, 40),
	new /datum/data/vending_product("magaversidin", /obj/item/reagent_containers/cup/bottle/magaversidin, 50),
	new /datum/data/vending_product("anagath", /obj/item/reagent_containers/cup/bottle/anagath, 50),
	new /datum/data/vending_product("chloral hydrate", /obj/item/reagent_containers/cup/bottle/chloralhydrate, 50),
	new /datum/data/vending_product("maganosis", /obj/item/reagent_containers/cup/bottle/maganosis, 150),
	new /datum/data/vending_product("warm test subject hat", /obj/item/clothing/head/vampire/blackbag, 35),
	new /datum/data/vending_product("100% GMO synthetic meat", /obj/item/food/meat/slab/meatproduct, 10),
	new /datum/data/vending_product("memory medipen", /obj/item/reagent_containers/hypospray/medipen/amnestics, 300),
	new /datum/data/vending_product("flubuster", /obj/item/reagent_containers/hypospray/medipen/flubuster, 750),
	new /datum/data/vending_product("amputation shears", /obj/item/shears, 600),
)

/obj/structure/retail/pentex/can_shop(mob/user)
	var/datum/job/vampire/assigned_role = user.mind?.assigned_role
	if(assigned_role && (/datum/job_department/pentex in assigned_role.departments_list))
		return TRUE
