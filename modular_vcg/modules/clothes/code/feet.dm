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

/obj/item/clothing/shoes/vampire/sandals
	name = "sandals"
	desc = "A pair of wooden sandals. Well carved, comfortable enough, beats being barefoot."
	icon_state = "sandals"
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "sandals"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
