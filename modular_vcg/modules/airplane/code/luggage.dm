/obj/structure/closet/crate/airplane_luggage
	name = "luggage container"
	desc = "A curved cargo container stuffed with checked bags. Every tag on them says DEN."

/obj/structure/closet/crate/airplane_luggage/PopulateContents()
	for(var/i in 1 to rand(2, 4))
		var/bag_type = pick(/obj/item/storage/backpack/duffelbag/airplane_luggage, /obj/item/storage/briefcase/airplane_luggage)
		new bag_type(src)

/// What a passenger packs, shared by both kinds of checked bag
/proc/pack_airplane_bag(obj/item/storage/bag)
	bag.desc += " The bag tag reads [pick(GLOB.last_names)], SFO to DEN."
	var/static/list/unders = list(
		/obj/item/clothing/under/vampire/black,
		/obj/item/clothing/under/vampire/business,
		/obj/item/clothing/under/vampire/clerk,
		/obj/item/clothing/under/vampire/emo,
		/obj/item/clothing/under/vampire/gothic,
		/obj/item/clothing/under/vampire/leatherpants,
		/obj/item/clothing/under/vampire/office,
		/obj/item/clothing/under/vampire/punk,
		/obj/item/clothing/under/vampire/red,
		/obj/item/clothing/under/vampire/rich,
		/obj/item/clothing/under/vampire/sport,
		/obj/item/clothing/under/vampire/suit,
		/obj/item/clothing/under/vampire/turtleneck_black,
		/obj/item/clothing/under/vampire/turtleneck_navy,
		/obj/item/clothing/under/vampire/turtleneck_red,
		/obj/item/clothing/under/vampire/turtleneck_white,
	)
	var/static/list/extras = list(
		/obj/item/clothing/suit/vampire/bomber_jacket_classic = 2,
		/obj/item/clothing/suit/vampire/coat = 2,
		/obj/item/clothing/suit/vampire/jacket = 2,
		/obj/item/clothing/suit/vampire/trench = 1,
		/obj/item/clothing/shoes/vampire/brown = 2,
		/obj/item/clothing/shoes/vampire/businessblack = 2,
		/obj/item/clothing/shoes/vampire/heels = 1,
		/obj/item/clothing/shoes/vampire/sneakers = 2,
		/obj/item/clothing/head/vampire/baseballcap = 1,
		/obj/item/clothing/head/vampire/beanie = 1,
		/obj/item/clothing/glasses/vampire/sun = 2,
		/obj/item/book/random = 3,
		/obj/item/newspaper = 2,
		/obj/item/toy/cards/deck = 2,
		/obj/item/storage/fancy/cigarettes = 2,
		/obj/item/lighter = 2,
		/obj/item/camera = 1,
		/obj/item/razor = 1,
		/obj/item/lipstick = 1,
		/obj/item/soap/deluxe = 1,
		/obj/item/vampirebook/bible = 1,
		/obj/item/storage/wallet/darkpack = 1,
		/obj/item/reagent_containers/cup/glass/bottle/whiskey = 1,
	)
	var/under_type = pick(unders)
	new under_type(bag)
	for(var/i in 1 to rand(1, 3))
		var/extra_type = pick_weight(extras)
		new extra_type(bag)
	// legal to check in, just not to carry on
	if(prob(5))
		var/blade_type = pick(/obj/item/knife/vamp, /obj/item/switchblade/vamp, /obj/item/melee/baseball_bat/vamp, /obj/item/vampire_stake)
		new blade_type(bag)

/obj/item/storage/backpack/duffelbag/airplane_luggage
	name = "checked duffel bag"
	desc = "Somebody's whole week, rolled up and stuffed in."

/obj/item/storage/backpack/duffelbag/airplane_luggage/PopulateContents()
	pack_airplane_bag(src)

/obj/item/storage/briefcase/airplane_luggage
	name = "checked suitcase"
	desc = "A hard shell suitcase with one wheel that doesn't turn."

/obj/item/storage/briefcase/airplane_luggage/PopulateContents()
	pack_airplane_bag(src)

/obj/structure/closet/crate/freezer/airplane_blood
	name = "medical courier freezer"
	desc = "Whole blood on its way to a Denver hospital. KEEP FROZEN. HUMAN BLOOD FOR TRANSFUSION."

/obj/structure/closet/crate/freezer/airplane_blood/PopulateContents()
	var/static/list/packs = list(
		/obj/item/reagent_containers/blood/o_plus = 4,
		/obj/item/reagent_containers/blood/a_plus = 3,
		/obj/item/reagent_containers/blood/b_plus = 2,
		/obj/item/reagent_containers/blood/o_minus = 1,
		/obj/item/reagent_containers/blood/a_minus = 1,
		/obj/item/reagent_containers/blood/ab_plus = 1,
	)
	for(var/i in 1 to 12)
		var/pack_type = pick_weight(packs)
		new pack_type(src)

/obj/structure/closet/crate/freezer/airplane_vitae
	name = "private courier cooler"
	desc = "A small cooler with no shipping label, just a wax seal and a note that says it is not to leave the hold."

/obj/structure/closet/crate/freezer/airplane_vitae/PopulateContents()
	for(var/i in 1 to 4)
		new /obj/item/reagent_containers/blood/vitae(src)

/obj/item/storage/toolbox/guncase/airplane
	name = "hard gun case"
	desc = "A locking hunting case with a DECLARED FIREARM tag zip tied to the handle."
	weapon_to_spawn = /obj/item/gun/ballistic/automatic/darkpack/huntrifle
	extra_to_spawn = null
	/// One box of rounds, packed separately like the airline asks
	var/ammo_to_spawn = /obj/item/ammo_box/darkpack/c556

/obj/item/storage/toolbox/guncase/airplane/PopulateContents()
	. = ..()
	desc += " The name on it is [pick(GLOB.last_names)]."
	new ammo_to_spawn(src)

/obj/item/storage/toolbox/guncase/airplane/lever
	weapon_to_spawn = /obj/item/gun/ballistic/rifle/darkpack/lever
	ammo_to_spawn = /obj/item/ammo_box/darkpack/c44

/obj/item/storage/toolbox/guncase/airplane/shotgun
	weapon_to_spawn = /obj/item/gun/ballistic/shotgun/vampire/doublebarrel
	ammo_to_spawn = /obj/item/ammo_box/darkpack/c12g/buck
