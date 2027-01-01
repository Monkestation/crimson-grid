/obj/item/reagent_containers/cup/bottle/wyrmtaint
	name = "worm seasoning bottle"
	desc = "Has a label on it saying faux." //wyrm faux
	list_reagents = list(/datum/reagent/wyrmtaint = 30)

/obj/item/reagent_containers/cup/bottle/magaloft
	name = "magaloft bottle"
	desc = "Happy times!"
	list_reagents = list(/datum/reagent/drug/happiness/magaloft = 30)

/obj/item/reagent_containers/cup/bottle/magafinil
	name = "magafinil bottle"
	desc = "Used for alertness."
	list_reagents = list(/datum/reagent/medicine/modafinil/magafinil = 30)

/obj/item/reagent_containers/cup/bottle/magaversidin
	name = "magaversidin bottle"
	desc = "Prevents memory loss in high doses."
	list_reagents = list(/datum/reagent/medicine/neurine/magaversidin = 30)

/obj/item/reagent_containers/cup/bottle/anagath
	name = "anagath bottle"
	desc = "The bottle itself smells faintly of iron"
	list_reagents = list(/datum/reagent/medicine/omnizine/anagath = 30)

/obj/item/reagent_containers/cup/bottle/maganosis
	name = "maganosis bottle"
	desc = "Smells of purple."
	list_reagents = list(/datum/reagent/drug/mushroomhallucinogen/maganosis = 30)

/obj/item/reagent_containers/applicator/pill/magaloft
	name = "magaloft pill"
	desc = "Used to alleviate anxiety and depression, proven to have no side effects*."
	list_reagents = list(/datum/reagent/drug/happiness/magaloft = 5)
	icon_state = "pill_happy"

/obj/item/reagent_containers/applicator/pill/magafinil
	name = "magafinil pill"
	desc = "Used to treat symptoms of drowsiness and sudden loss of consciousness."
	list_reagents = list(/datum/reagent/consumable/sugar = 5, /datum/reagent/medicine/synaptizine = 5, /datum/reagent/medicine/modafinil/magafinil = 3)
	icon_state = "pill15"

/obj/item/reagent_containers/applicator/pill/magaversidin
	name = "magaversidin pill"
	desc = "Used to treat symptoms of Alzheimer's."
	list_reagents = list(/datum/reagent/medicine/neurine/magaversidin = 2)
	icon_state = "pill17"

/obj/item/reagent_containers/hypospray/medipen/flubuster
	name = "flubuster"
	desc = "Very effective cold and flu relief product containing a broad and wide spectrum of all medicine and drugs from cold medicine to stimulants to painkillers."
	brand = "magadon"
	list_reagents = list(
		/datum/reagent/medicine/stimulants = 20,
		/datum/reagent/medicine/omnizine = 10,
		/datum/reagent/medicine/modafinil/magafinil = 5,
		/datum/reagent/medicine/morphine = 5,
		/datum/reagent/drug/happiness/magaloft = 5,
		/datum/reagent/wyrmtaint = 5
		)
	volume = 50
	amount_per_transfer_from_this = 50
	label_examine = FALSE

/obj/item/reagent_containers/hypospray/medipen/amnestics
	name = "amnestics"
	desc = "This medipen dosen't have any labels or anything."
	list_reagents = list(/datum/reagent/medicine/neurine/magaversidin = 20)
	volume = 20
	amount_per_transfer_from_this = 20
	label_examine = FALSE

/obj/item/storage/pill_bottle/magaloft
	name = "bottle of magaloft antidepressants"
	desc = "Antidepressants with no proven side effects*."
	brand = "magadon"
	spawn_count = 7
	spawn_type = /obj/item/reagent_containers/applicator/pill/magaloft

/obj/item/storage/pill_bottle/magafinil
	name = "bottle of magafinil pills"
	desc = "A bottle of magafinil pills used to help prevent drowsiness and increase alertness."
	brand = "magadon"
	spawn_count = 7
	spawn_type = /obj/item/reagent_containers/applicator/pill/magafinil

/obj/item/storage/pill_bottle/magaversidin
	name = "bottle of magaversidin pills"
	desc = "A bottle of magaversidin pills used to treat Alzheimer's. There is a back with a small and tiny fine print."
	brand = "magadon"
	spawn_count = 7
	spawn_type = /obj/item/reagent_containers/applicator/pill/magaversidin

/obj/item/storage/box/amnestics
	name = "box of amnestics"
	desc = "A box full of amnestics MediPens."
	illustration = "epipen"

/obj/item/storage/box/amnestics/PopulateContents()
	for(var/i in 1 to 7)
		new /obj/item/reagent_containers/hypospray/medipen/amnestics(src)

/obj/item/storage/box/flubuster
	name = "box of flubusters"
	desc = "A box full of flubusters MediPens."
	illustration = "epipen"

/obj/item/storage/box/flubuster/PopulateContents()
	for(var/i in 1 to 7)
		new /obj/item/reagent_containers/hypospray/medipen/flubuster(src)

/obj/item/food/burger/sloppy_moe/wyrm
	food_reagents = list(
		/datum/reagent/consumable/nutriment/fat = 5,
		/datum/reagent/wyrmtaint = 5
	)

/obj/item/storage/box/papersack/otolleys_meal
	name = "$3 meal deal"
	desc = "Yeah this 3 dollar meal deal is sweet huh?"
	custom_price = 3

/obj/item/storage/box/papersack/otolleys_meal/PopulateContents()
	new /obj/item/food/burger/sloppy_moe/wyrm(src)
	new /obj/item/reagent_containers/cup/soda_cans/summer_thaw(src)
	new /obj/item/food/chips(src)
