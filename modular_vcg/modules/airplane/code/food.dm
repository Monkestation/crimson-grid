/obj/item/food/cnds/pretzel/airline
	name = "complimentary pretzels"
	desc = "A tiny foil bag of salted pretzels. You count eleven."
	food_reagents = list(
		/datum/reagent/consumable/nutriment = 2,
		/datum/reagent/consumable/salt = 1,
	)
	tastes = list("salt" = 2, "pretzel" = 2)
	foodtypes = JUNKFOOD | GRAIN

/obj/item/food/cookie/airline
	name = "complimentary cookie"
	desc = "A thin caramelised biscuit in a plastic wrapper. Somehow the best part of the flight."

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

/obj/item/airsickness_bag
	name = "airsickness bag"
	desc = "A waxed paper bag. Keep it in your hand when the plane starts shaking."
	icon = 'modular_vcg/modules/airplane/icons/airplane_items.dmi'
	icon_state = "sickbag"
	w_class = WEIGHT_CLASS_TINY
	resistance_flags = FLAMMABLE
	/// Whether someone has already been sick into it
	var/used = FALSE

/obj/item/airsickness_bag/proc/catch_vomit(mob/living/carbon/sick)
	used = TRUE
	name = "used airsickness bag"
	desc = "It is warm. Do not open it."
	icon_state = "sickbag_used"
	playsound(sick, 'sound/effects/splat.ogg', 30, TRUE)
	sick.visible_message(span_warning("[sick] throws up into [src]."), span_warning("You throw up into [src]. Good thing you were holding it."))

/obj/item/storage/box/airsickness_bags
	name = "box of airsickness bags"
	desc = "For the passengers who did not read the safety card."

/obj/item/storage/box/airsickness_bags/PopulateContents()
	for(var/i in 1 to 7)
		new /obj/item/airsickness_bag(src)
