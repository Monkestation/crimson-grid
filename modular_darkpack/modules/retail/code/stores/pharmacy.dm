/obj/structure/retail/pharmacy
	product_types = list(
		/obj/item/stack/medical/bruise_pack,
		/obj/item/stack/medical/ointment,
		/obj/item/stack/medical/wrap/gauze,
		/obj/item/stack/medical/suture,
		/obj/item/stack/medical/mesh,
	)
	products_list = list(
		new /datum/data/vending_product("potassium iodide pill bottle", /obj/item/storage/pill_bottle/potassiodide),
		new /datum/data/vending_product("latex gloves", /obj/item/clothing/gloves/vampire/latex, 150),
		new /datum/data/vending_product("iron pill bottle", /obj/item/storage/pill_bottle/iron, 150),
		new /datum/data/vending_product("inhaler canister", /obj/item/reagent_containers/inhaler_canister/albuterol/asthma, 150),
		new /datum/data/vending_product("ephedrine pill bottle", /obj/item/storage/pill_bottle/ephedrine),
		new /datum/data/vending_product("box of syringes", /obj/item/storage/box/syringes, 300),
		new /datum/data/vending_product("inhaler", /obj/item/inhaler/albuterol/asthma, 400),
		new /datum/data/vending_product("cane", /obj/item/cane),
		new /datum/data/vending_product("white cane", /obj/item/cane/white),
		new /datum/data/vending_product("crutch", /obj/item/cane/crutch),
		new /datum/data/vending_product("wooden crutch", /obj/item/cane/crutch/wood),
		new /datum/data/vending_product("empty blood bag", /obj/item/reagent_containers/blood/empty),
		new /datum/data/vending_product("tourniquet", /obj/item/tourniquet, 100),
		new /datum/data/vending_product("stethoscope", /obj/item/clothing/neck/stethoscope, 50),
		new /datum/data/vending_product("head mirror", /obj/item/clothing/head/utility/head_mirror, 50),
		new /datum/data/vending_product("medical belt", /obj/item/storage/belt/medical, 100),
		new /datum/data/vending_product("paramedic belt", /obj/item/storage/belt/medical/paramedic, 100),
		new /datum/data/vending_product("reflex hammer", /obj/item/reflexhammer, 30),
// CRIMSON EDIT ADD START - Medkit to Pharmacy
		new /datum/data/vending_product("Empty Medical Kit", /obj/item/storage/medkit/darkpack, 200),
		new /datum/data/vending_product("Medical Kit", /obj/item/storage/medkit/darkpack/standard, 500),
		new /datum/data/vending_product("Individual First Aid Kit", /obj/item/storage/medkit/darkpack/ifak, 500),
		new /datum/data/vending_product("Doctor's Kit", /obj/item/storage/medkit/darkpack/doctor, 900),
		new /datum/data/vending_product("Advanced Medical Kit", /obj/item/storage/medkit/darkpack/advanced, 1200),
		new /datum/data/vending_product("Burn Kit", /obj/item/storage/medkit/darkpack/burn, 600),
		new /datum/data/vending_product("Toxin Treatment Kit", /obj/item/storage/medkit/darkpack/tox, 700),
		new /datum/data/vending_product("Brute Treatment Kit", /obj/item/storage/medkit/darkpack/brute, 700),
		new /datum/data/vending_product("Oxygen Deprivation Kit", /obj/item/storage/medkit/darkpack/oxy, 700),
// CRIMSON EDIT ADD END - Medkit to Pharmacy
// CRIMSON EDIT ADD START - Shop Inventories Additions
		new /datum/data/vending_product("psicodine pill bottle", /obj/item/storage/pill_bottle/psicodine, 150),
		new /datum/data/vending_product("multiver pill bottle", /obj/item/storage/pill_bottle/multiver, 150),
		new /datum/data/vending_product("epinephrine medipen", /obj/item/reagent_containers/hypospray/medipen, 100),
		new /datum/data/vending_product("dental pliers", /obj/item/wirecutters/pliers, 300),
		new /datum/data/vending_product("thermometer", /obj/item/thermometer, 20),
		new /datum/data/vending_product("small beaker", /obj/item/reagent_containers/cup/beaker, 50),
		new /datum/data/vending_product("large beaker", /obj/item/reagent_containers/cup/beaker/large, 100),
		new /datum/data/vending_product("extra large beaker", /obj/item/reagent_containers/cup/beaker/plastic, 150),
		new /datum/data/vending_product("dropper", /obj/item/reagent_containers/dropper, 20),
// CRIMSON EDIT ADD END - Shop Inventories Additions
// CRIMSON EDIT ADD START - Magadon Drugs
		new /datum/data/vending_product("magafinil pill bottle", /obj/item/storage/pill_bottle/magafinil, 200),
		new /datum/data/vending_product("magaloft pill bottle", /obj/item/storage/pill_bottle/magaloft, 250),
		new /datum/data/vending_product("magaversidin pill bottle", /obj/item/storage/pill_bottle/magaversidin, 300),
		new /datum/data/vending_product("magabreathe canister", /obj/item/tank/internals/emergency_oxygen/wyrm_combatstims, 3000),
		new /datum/data/vending_product("magabreathe applicator mask", /obj/item/clothing/mask/gas/darkpack/tactical, 800),//

// CRIMSON EDIT ADD END - Magadon Drugs
	)
