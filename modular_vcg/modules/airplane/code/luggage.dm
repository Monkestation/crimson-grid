/obj/structure/closet/crate/airplane_luggage
	name = "luggage container"
	desc = "A curved cargo container stuffed with checked bags. Every tag on them says DEN."

/obj/structure/closet/crate/airplane_luggage/PopulateContents()
	for(var/i in 1 to rand(2, 4))
		var/bag_type = pick(/obj/item/storage/backpack/duffelbag/airplane_luggage, /obj/item/storage/briefcase/airplane_luggage)
		new bag_type(src)

/// What a passenger packs, shared by both kinds of checked bag. Each bag belongs to one kind of traveller.
/proc/pack_airplane_bag(obj/item/storage/bag)
	bag.desc += " The bag tag reads [pick(GLOB.last_names)], SFO to DEN."
	var/static/list/travellers = list(
		"business" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/business, /obj/item/clothing/under/vampire/office, /obj/item/clothing/under/vampire/suit, /obj/item/clothing/under/vampire/suit/female, /obj/item/clothing/under/vampire/fancy_gray, /obj/item/clothing/shoes/vampire/businessblack, /obj/item/clothing/shoes/vampire/businesstip, /obj/item/clothing/suit/vampire/fancy_gray, /obj/item/clothing/neck/vampire/scarf),
			"stuff" = list(/obj/item/folder/blue, /obj/item/clipboard, /obj/item/pen/fountain, /obj/item/taperecorder, /obj/item/paper, /obj/item/storage/fancy/cigarettes/cigars, /obj/item/reagent_containers/cup/glass/flask/gold, /obj/item/storage/pill_bottle/prescription_stimulant, /obj/item/stack/dollar/hundred, /obj/item/card/credit/rich),
		),
		"tourist" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/sport, /obj/item/clothing/under/vampire/red, /obj/item/clothing/under/vampire/black, /obj/item/clothing/head/vampire/baseballcap, /obj/item/clothing/head/vampire/straw_hat, /obj/item/clothing/glasses/vampire/sun, /obj/item/clothing/shoes/vampire/sneakers, /obj/item/clothing/shoes/vampire/white),
			"stuff" = list(/obj/item/camera, /obj/item/camera_film, /obj/item/binoculars, /obj/item/storage/photo_album, /obj/item/food/chips, /obj/item/food/pistachios, /obj/item/reagent_containers/cup/soda_cans/vampirecola, /obj/item/storage/wallet/darkpack, /obj/item/stack/dollar/twenty),
		),
		"skier" = list(
			"clothes" = list(/obj/item/clothing/suit/vampire/coat/winter, /obj/item/clothing/suit/vampire/coat/winter/alt, /obj/item/clothing/head/vampire/beanie, /obj/item/clothing/head/vampire/ushanka, /obj/item/clothing/neck/vampire/scarf/red, /obj/item/clothing/neck/vampire/scarf/blue, /obj/item/clothing/gloves/vampire/leather, /obj/item/clothing/shoes/vampire/brownfur, /obj/item/clothing/under/vampire/turtleneck_white),
			"stuff" = list(/obj/item/reagent_containers/cup/glass/flask, /obj/item/food/chocolatebar, /obj/item/food/sosjerky, /obj/item/toy/snowball, /obj/item/camera, /obj/item/clothing/glasses/vampire/yellow, /obj/item/reagent_containers/cup/glass/coffee/vampire),
		),
		"student" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/emo, /obj/item/clothing/under/vampire/punk, /obj/item/clothing/under/vampire/scenepink, /obj/item/clothing/under/vampire/scenemoody, /obj/item/clothing/suit/hooded/hoodie, /obj/item/clothing/suit/vampire/jacket/punk, /obj/item/clothing/shoes/vampire/sneakers/red, /obj/item/clothing/head/vampire/beanie/black),
			"stuff" = list(/obj/item/book/random, /obj/item/paper, /obj/item/pen, /obj/item/food/chips, /obj/item/food/candy, /obj/item/reagent_containers/cup/glass/bottle/beer/vampire, /obj/item/storage/fancy/rollingpapers, /obj/item/lighter/greyscale, /obj/item/toy/cards/deck, /obj/item/storage/dice, /obj/item/toy/eightball),
		),
		"grandparent" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/turtleneck_navy, /obj/item/clothing/under/vampire/clerk, /obj/item/clothing/suit/vampire/shawl_white, /obj/item/clothing/suit/vampire/coat/alt, /obj/item/clothing/glasses/regular, /obj/item/clothing/shoes/vampire/brown, /obj/item/clothing/under/misc/pj/blue),
			"stuff" = list(/obj/item/vampirebook/bible, /obj/item/storage/photo_album, /obj/item/food/cookie, /obj/item/food/candy, /obj/item/gift, /obj/item/storage/pill_bottle/multiver, /obj/item/storage/pill_bottle/iron, /obj/item/storage/pill_bottle/potassiodide, /obj/item/reagent_containers/cup/glass/mug/tea/jasmine, /obj/item/stack/dollar/five),
		),
		"musician" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/leatherpants, /obj/item/clothing/under/vampire/biker, /obj/item/clothing/suit/vampire/jacket/cropped, /obj/item/clothing/suit/vampire/bomber_jacket_classic, /obj/item/clothing/shoes/vampire/jackboots/punk, /obj/item/clothing/glasses/vampire/red),
			"stuff" = list(/obj/item/instrument/harmonica, /obj/item/instrument/violin, /obj/item/instrument/recorder, /obj/item/instrument/trumpet, /obj/item/reagent_containers/cup/glass/bottle/whiskey, /obj/item/storage/fancy/cigarettes, /obj/item/lighter, /obj/item/paper),
		),
		"churchgoer" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/black, /obj/item/clothing/under/vampire/gown_white, /obj/item/clothing/suit/vampire/shawl_black, /obj/item/clothing/neck/vampire/prayerbeads, /obj/item/clothing/head/vampire/prayer_veil, /obj/item/clothing/shoes/vampire/businessblack),
			"stuff" = list(/obj/item/vampirebook/bible, /obj/item/vampirebook/quran, /obj/item/storage/fancy/candle_box, /obj/item/food/cookie, /obj/item/pen, /obj/item/paper),
		),
		"goth" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/gothic, /obj/item/clothing/under/vampire/gown_black, /obj/item/clothing/under/vampire/scenezim, /obj/item/clothing/suit/vampire/trench, /obj/item/clothing/shoes/vampire/jackboots/high, /obj/item/clothing/mask/vampire/venetian_mask, /obj/item/clothing/gloves/vampire/leather),
			"stuff" = list(/obj/item/toy/cards/deck/tarot, /obj/item/storage/fancy/candle_box, /obj/item/lipstick/random, /obj/item/book/random, /obj/item/reagent_containers/cup/glass/bottle/wine, /obj/item/toy/plush/goatplushie, /obj/item/storage/pill_bottle/psicodine),
		),
		"partier" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/sexy, /obj/item/clothing/under/vampire/burlesque, /obj/item/clothing/under/vampire/sceneleopard, /obj/item/clothing/suit/vampire/coat/leopard, /obj/item/clothing/shoes/vampire/heels/red, /obj/item/clothing/shoes/vampire/heels),
			"stuff" = list(/obj/item/reagent_containers/cup/glass/bottle/champagne, /obj/item/reagent_containers/cup/glass/bottle/vodka, /obj/item/reagent_containers/cup/glass/bottle/rum, /obj/item/lipstick/random, /obj/item/storage/pill_bottle/happy, /obj/item/storage/fancy/cigarettes, /obj/item/stack/dollar/fifty),
		),
		"outdoorsman" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/mechanic, /obj/item/clothing/under/vampire/military_fatigues, /obj/item/clothing/suit/vampire/coat/milparka, /obj/item/clothing/head/vampire/cowboy/armorless, /obj/item/clothing/shoes/vampire/jackboots/work, /obj/item/clothing/gloves/vampire/work),
			"stuff" = list(/obj/item/fishing_rod, /obj/item/storage/box/fishing_lures, /obj/item/flashlight, /obj/item/binoculars, /obj/item/food/sosjerky, /obj/item/reagent_containers/cup/glass/flask, /obj/item/storage/box/matches, /obj/item/cigarette/pipe),
		),
		"parent" = list(
			"clothes" = list(/obj/item/clothing/under/vampire/turtleneck_red, /obj/item/clothing/under/vampire/clerk/female, /obj/item/clothing/under/misc/pj/red, /obj/item/clothing/suit/vampire/jacket, /obj/item/clothing/shoes/vampire/sneakers),
			"stuff" = list(/obj/item/toy/plush/beeplushie, /obj/item/toy/plush/carpplushie, /obj/item/toy/plush/moth, /obj/item/toy/rubberpig, /obj/item/storage/crayons, /obj/item/food/cookie, /obj/item/food/candy, /obj/item/reagent_containers/cup/soda_cans/vampiresoda, /obj/item/storage/pill_bottle/ondansetron, /obj/item/stack/medical/bandage),
		),
	)
	// anyone might have packed these
	var/static/list/common = list(
		/obj/item/book/random = 3,
		/obj/item/newspaper = 2,
		/obj/item/toy/cards/deck = 1,
		/obj/item/storage/fancy/cigarettes = 2,
		/obj/item/lighter = 2,
		/obj/item/razor = 1,
		/obj/item/soap/deluxe = 2,
		/obj/item/bedsheet/blue = 1,
		/obj/item/pillow/random = 1,
		/obj/item/clothing/glasses/vampire/sun = 1,
		/obj/item/reagent_containers/cup/glass/vampirewater = 2,
		/obj/item/food/vampire/nugget = 1,
		/obj/item/storage/wallet/darkpack = 1,
		/obj/item/stack/dollar/ten = 1,
		/obj/item/smartphone/clean = 1,
	)
	var/static/list/medicine = list(
		/obj/item/storage/pill_bottle/ondansetron = 3,
		/obj/item/storage/pill_bottle/multiver = 2,
		/obj/item/storage/pill_bottle/psicodine = 2,
		/obj/item/storage/pill_bottle/epinephrine = 1,
		/obj/item/storage/pill_bottle/iron = 1,
		/obj/item/storage/pill_bottle/estrogen = 1,
		/obj/item/stack/medical/bandage = 2,
		/obj/item/stack/medical/wrap/gauze = 2,
		/obj/item/stack/medical/ointment = 1,
		/obj/item/storage/medkit/darkpack/standard = 1,
	)
	var/list/traveller = travellers[pick(travellers)]
	var/list/clothes = traveller["clothes"]
	var/list/stuff = traveller["stuff"]
	for(var/i in 1 to rand(2, 3))
		var/clothing_type = pick(clothes)
		new clothing_type(bag)
	for(var/i in 1 to rand(1, 3))
		var/stuff_type = pick(stuff)
		new stuff_type(bag)
	if(prob(60))
		var/common_type = pick_weight(common)
		new common_type(bag)
	if(prob(25))
		var/medicine_type = pick_weight(medicine)
		new medicine_type(bag)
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
	// one of every type, then the rest in about the proportions people have them
	var/static/list/packs = list(
		/obj/item/reagent_containers/blood/o_plus = 36,
		/obj/item/reagent_containers/blood/a_plus = 28,
		/obj/item/reagent_containers/blood/b_plus = 20,
		/obj/item/reagent_containers/blood/ab_plus = 5,
		/obj/item/reagent_containers/blood/o_minus = 4,
		/obj/item/reagent_containers/blood/a_minus = 3,
		/obj/item/reagent_containers/blood/b_minus = 1,
		/obj/item/reagent_containers/blood/ab_minus = 1,
	)
	for(var/pack_type in packs)
		new pack_type(src)
	for(var/i in 1 to 8)
		var/pack_type = pick_weight(packs)
		new pack_type(src)

/obj/structure/closet/crate/freezer/airplane_vitae
	name = "private courier cooler"
	desc = "A small cooler with no shipping label, just a wax seal and a note that says it is not to leave the hold."

/obj/structure/closet/crate/freezer/airplane_vitae/PopulateContents()
	for(var/i in 1 to 8)
		new /obj/item/reagent_containers/blood/vitae(src)

/obj/item/storage/toolbox/guncase/airplane
	name = "hard gun case"
	desc = "A locking hunting case with a DECLARED FIREARM tag zip tied to the handle."
	icon = 'modular_vcg/modules/airplane/icons/gun_case.dmi'
	icon_state = "gun_case"
	inhand_icon_state = "gun_case"
	lefthand_file = 'modular_vcg/modules/airplane/icons/gun_case_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/airplane/icons/gun_case_righthand.dmi'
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

/obj/structure/closet/crate/critter/airplane_pet
	name = "pet crate"
	desc = "An airline pet crate with LIVE ANIMAL stickers on every side and a water bottle zip tied to the door."

/obj/structure/closet/crate/critter/airplane_pet/PopulateContents()
	var/static/list/pets = list(
		/mob/living/basic/pet/dog/darkpack/black = 2,
		/mob/living/basic/pet/dog/darkpack/ginger = 2,
		/mob/living/basic/pet/dog/darkpack/gray = 2,
		/mob/living/basic/pet/dog/darkpack/red = 2,
		/mob/living/basic/pet/dog/darkpack/white = 2,
		/mob/living/basic/pet/dog/bullterrier = 2,
		/mob/living/basic/pet/dog/pug = 2,
		/mob/living/basic/pet/dog/corgi = 1,
		/mob/living/basic/pet/cat/darkpack = 3,
		/mob/living/basic/pet/cat/tabby = 2,
		/mob/living/basic/pet/fox/docile = 1,
		/mob/living/basic/parrot = 1,
		/mob/living/basic/turtle = 1,
		/mob/living/basic/snake/banded/harmless = 1,
	)
	var/pet_type = pick_weight(pets)
	new pet_type(src)

/obj/item/pet_carrier/airplane
	desc = "A pet carrier with an airline tag on the handle. Something inside is very unhappy about the altitude."
	open = FALSE
	// unlocked, the animal just pushes the door open and wanders off down the aisle
	locked = TRUE

/obj/item/pet_carrier/airplane/Initialize(mapload)
	. = ..()
	var/static/list/pets = list(
		/mob/living/basic/pet/cat/darkpack = 3,
		/mob/living/basic/pet/cat/tabby = 2,
		/mob/living/basic/pet/cat/kitten = 2,
		/mob/living/basic/pet/dog/corgi/puppy = 1,
		/mob/living/basic/rabbit = 2,
		/mob/living/basic/mouse/white = 1,
		/mob/living/basic/axolotl = 1,
		/mob/living/basic/lizard = 1,
		/mob/living/basic/frog = 1,
	)
	var/pet_type = pick_weight(pets)
	add_occupant(new pet_type(src))
	update_appearance()
