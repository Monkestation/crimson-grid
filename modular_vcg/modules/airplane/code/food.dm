/obj/item/food/cnds/pretzel/airline
	name = "complimentary pretzels"
	desc = "A tiny foil bag of salted pretzels with the TransAm Air logo on it. You count eleven."
	food_reagents = list(
		/datum/reagent/consumable/nutriment = 2,
		/datum/reagent/consumable/salt = 1,
	)
	tastes = list("salt" = 2, "pretzel" = 2)
	foodtypes = JUNKFOOD | GRAIN

/obj/item/food/cookie/airline
	name = "complimentary cookie"
	desc = "A thin caramelised biscuit in a TransAm Air wrapper. Somehow the best part of the flight."

/obj/item/storage/box/airline_pretzels
	name = "box of complimentary pretzels"
	desc = "Exactly enough pretzels for nobody to be happy."

/obj/item/storage/box/airline_pretzels/PopulateContents()
	for(var/i in 1 to 7)
		new /obj/item/food/cnds/pretzel/airline(src)

/obj/item/storage/box/airline_cookies
	name = "box of complimentary cookies"
	desc = "The flight attendants guard these with their lives."

/obj/item/storage/box/airline_cookies/PopulateContents()
	for(var/i in 1 to 7)
		new /obj/item/food/cookie/airline(src)
