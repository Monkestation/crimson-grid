/obj/machinery/vending/airplane_galley
	name = "galley stores"
	desc = "Catering stock for the flight. However much you take out, there is always more behind the panel."
	product_ads = "Chicken or pasta?;Mind the trolley.;Please return your tray table to the upright position.;Complimentary, like the turbulence."
	icon_state = "dinnerware"
	panel_type = "panel4"
	all_products_free = TRUE
	default_price = 0
	extra_price = 0
	product_categories = list(
		list(
			"name" = "Ingredients",
			"icon" = FA_ICON_EGG,
			"products" = list(
				/obj/item/reagent_containers/condiment/flour = 5,
				/obj/item/reagent_containers/condiment/rice = 5,
				/obj/item/reagent_containers/condiment/sugar = 5,
				/obj/item/reagent_containers/condiment/milk = 5,
				/obj/item/reagent_containers/condiment/enzyme = 2,
				/obj/item/reagent_containers/condiment/peppermill = 2,
				/obj/item/storage/fancy/egg_box = 5,
				/obj/item/food/meat/slab = 5,
				/obj/item/food/cheese/wheel = 2,
				/obj/item/food/grown/tomato = 5,
				/obj/item/food/grown/potato = 5,
				/obj/item/food/grown/onion = 5,
			),
		),
		list(
			"name" = "Dinnerware",
			"icon" = FA_ICON_UTENSILS,
			"products" = list(
				/obj/item/reagent_containers/cup/glass/drinkingglass = 10,
				/obj/item/reagent_containers/cup/glass/drinkingglass/shotglass = 10,
				/obj/item/reagent_containers/cup/glass/sillycup = 10,
				/obj/item/plate = 10,
				/obj/item/reagent_containers/cup/bowl = 10,
				/obj/item/kitchen/fork = 10,
				/obj/item/kitchen/spoon = 10,
				/obj/item/knife/kitchen = 2,
				/obj/item/storage/bag/tray = 5,
			),
		),
		list(
			"name" = "Snacks and Drinks",
			"icon" = FA_ICON_MUG_HOT,
			"products" = list(
				/obj/item/storage/box/airline_pretzels = 5,
				/obj/item/storage/box/airline_cookies = 5,
				/obj/item/reagent_containers/cup/glass/coffee = 10,
				/obj/item/reagent_containers/cup/glass/waterbottle = 10,
				/obj/item/reagent_containers/cup/soda_cans/cola = 10,
				/obj/item/reagent_containers/cup/glass/bottle/juice/orangejuice = 5,
			),
		),
	)

/obj/machinery/vending/airplane_galley/on_dispense(obj/item/vended_item, dispense_returned = FALSE)
	. = ..()
	if(!vended_item || dispense_returned)
		return
	for(var/datum/data/vending_product/record as anything in product_records)
		if(record.product_path == vended_item.type)
			record.amount = record.max_amount
			return

/obj/machinery/vending/airplane_galley/ui_data(mob/user)
	. = ..()
	.["infinite_stock"] = TRUE

/// Rolling cart the cabin crew push down the aisles. Click to see what is left, drag it around to serve.
/obj/structure/galley_trolley
	name = "galley trolley"
	desc = "A narrow catering trolley that fits down the aisle and into every ankle on the way."
	icon = 'icons/obj/service/kitchen.dmi'
	icon_state = "foodcart"
	density = TRUE
	anchored = FALSE

/obj/structure/galley_trolley/Initialize(mapload)
	. = ..()
	create_storage(max_slots = 21, max_specific_storage = WEIGHT_CLASS_NORMAL, max_total_storage = 42)
	if(mapload)
		populate_trolley()

/// Fills the trolley with a round of snacks and drinks.
/obj/structure/galley_trolley/proc/populate_trolley()
	new /obj/item/storage/box/airline_pretzels(src)
	new /obj/item/storage/box/airline_cookies(src)
	new /obj/item/storage/box/airsickness_bags(src)
	for(var/i in 1 to 4)
		new /obj/item/reagent_containers/cup/glass/waterbottle(src)
		new /obj/item/reagent_containers/cup/glass/coffee(src)
	for(var/i in 1 to 3)
		new /obj/item/reagent_containers/cup/soda_cans/cola(src)
		new /obj/item/reagent_containers/cup/glass/bottle/juice/orangejuice(src)

/obj/structure/galley_trolley/attack_hand(mob/living/user, list/modifiers)
	. = ..()
	if(.)
		return
	return atom_storage?.open_storage(user)
