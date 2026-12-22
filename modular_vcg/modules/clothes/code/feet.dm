/obj/item/clothing/shoes/vampire/harness_boots
	name = "harness boots"
	desc = "A pair of black leather boots with a harness."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "harness1"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/shoes/vampire/harness_boots/brown
	name = "brown harness boots"
	desc = "A pair of brown leather boots with a harness."
	icon_state = "harness2"

/obj/item/clothing/shoes/vampire/brownfur/Initialize(mapload)
	. = ..()
	create_storage(max_slots = 1, storage_type = /datum/storage/pockets/shoes)

/obj/item/clothing/shoes/vampire/blackfur/Initialize(mapload)
	. = ..()
	create_storage(max_slots = 1, storage_type = /datum/storage/pockets/shoes)

/obj/item/clothing/shoes/vampire/jackboots/punk/Initialize(mapload)
	. = ..()
	create_storage(max_slots = 1, storage_type = /datum/storage/pockets/shoes)

/obj/item/clothing/shoes/vampire/jackboots/high/Initialize(mapload)
	. = ..()
	create_storage(max_slots = 1, storage_type = /datum/storage/pockets/shoes)

/obj/item/clothing/shoes/galoshes/cdc
	desc = "A pair of green rubber boots, designed to prevent slipping on wet surfaces."
	name = "biological containment boots"
	icon_state = "boots_cleaning_green"
	brand = "CDC"
	slowdown = 0
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
