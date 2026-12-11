
// Knight Armor Stuff

/datum/supply_pack/weapons/platearmor/blue
	name = "Plate Armor (Blue)"
	desc = "Contains a complete set of knightly armor. Outdated but effective."
	cost = 2500
	contains = list(/obj/item/clothing/suit/armor/riot/knight/blue,
					/obj/item/clothing/head/helmet/knight/blue)
	crate_name = "armor crate"

/datum/supply_pack/weapons/platearmor/green
	name = "Plate Armor (Green)"
	desc = "Contains a complete set of knightly armor. Outdated but effective."
	cost = 2500
	contains = list(/obj/item/clothing/suit/armor/riot/knight,
					/obj/item/clothing/head/helmet/knight)
	crate_name = "armor crate"

/datum/supply_pack/weapons/platearmor/red
	name = "Plate Armor (Red)"
	desc = "Contains a complete set of knightly armor. Outdated but effective."
	cost = 2500
	contains = list(/obj/item/clothing/suit/armor/riot/knight/red,
					/obj/item/clothing/head/helmet/knight/red)
	crate_name = "armor crate"

/datum/supply_pack/weapons/platearmor/yellow
	name = "Plate Armor (Yellow)"
	desc = "Contains a complete set of knightly armor. Outdated but effective."
	cost = 2500
	contains = list(/obj/item/clothing/suit/armor/riot/knight/yellow,
					/obj/item/clothing/head/helmet/knight/yellow)
	crate_name = "armor crate"

/datum/supply_pack/emergency/bio
	name = "Biological Emergency Crate"
	desc = "This crate includes 2 complete bio suits, along with a box containing sterile masks and latex gloves, providing effective protection against viruses. Sent directly from the CDC"
	cost = CARGO_CRATE_VALUE * 2
	contains = list(/obj/item/clothing/suit/bio_suit/cdc = 2,
					/obj/item/clothing/head/bio_hood/cdc = 2,
					/obj/item/clothing/shoes/galoshes/cdc = 2,
					/obj/item/reagent_containers/syringe/antiviral = 2,
					/obj/item/clothing/gloves/vampire/cleaning/green = 2,
					/obj/item/storage/box/masks,
					/obj/item/storage/box/gloves,
					/obj/item/tank/internals/oxygen = 4
				)
	crate_name = "bio suit crate"
