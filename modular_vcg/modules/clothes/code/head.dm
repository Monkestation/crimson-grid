/obj/item/clothing/head/fedora/vampire  // Da High-Rollahs
	name = "grey fedora"
	desc = "a classy hat usually worn by wise guys."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "fedora_grey"
	hair_mask = /datum/hair_mask/standard_hat_low
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/head/fedora/vampire/Initialize(mapload)
	. = ..()

/obj/item/clothing/head/fedora/vampire/tan
	name = "tan fedora"
	icon_state = "fedora_tan"
	inhand_icon_state = null

/obj/item/clothing/head/fedora/vampire/sage
	name = "sage fedora"
	icon_state = "fedora_sage"
	inhand_icon_state = null

/obj/item/clothing/head/flathat/vampire  //Da GOONS
	name = "grey flatcap"
	desc = "a flat hat usually worn by tough guys."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "flatcap_grey"
	hair_mask = /datum/hair_mask/standard_hat_low
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/head/flathat/vampire/Initialize(mapload)
	. = ..()

/obj/item/clothing/head/flathat/vampire/tan
	name = "tan flatcap"
	icon_state = "flatcap_tan"
	inhand_icon_state = null

/obj/item/clothing/head/flathat/vampire/sage
	name = "sage flatcap"
	icon_state = "flatcap_sage"
	inhand_icon_state = null

/obj/item/clothing/head/baseballcap/vampire  //For yall
	name = "red baseball cap"
	desc = "a baseball cap worn by the average sports fan."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "baseball_red"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/head/baseballcap/vampire/blue
	name = "blue baseball cap"
	icon_state = "baseball_blue"
	inhand_icon_state = null

/obj/item/clothing/head/baseballcap/vampire/green
	name = "green baseball cap"
	icon_state = "baseball_green"
	inhand_icon_state = null

/obj/item/clothing/head/vampire/voodoohat
	name = "voodoo hat"
	desc = "a fantastically fancy hat worn by the eccentric."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn_32x40.dmi'
	icon_state = "voodoo_hat"
	worn_y_offset = 1
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
	custom_price = 150

/// ARMOR

/obj/item/clothing/head/vampire/bikehelmet
	name = "black bike helmet"
	desc = "A black helmet.. Deja Vu?.. "
	flags_inv = HIDEMASK|HIDEEARS|HIDEEYES|HIDEHAIR
	armor_type = /datum/armor/bike_helmet
	flags_cover = HEADCOVERSEYES | HEADCOVERSMOUTH | PEPPERPROOF
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "black_bikehelmet"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
	custom_price = 200

/obj/item/clothing/head/bio_hood/cdc
	name = "CDC biological containment hood"
	desc = "A biological containment hood directly from the CDC. Or the surplus store"
	armor_type = /datum/armor/bio_suit_cdc
	brand = "CDC"
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "cdc_hazmat_hood_blue"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/head/bio_hood/cdc/lime
	name = "green biological containment suit"
	desc = "A biological containment hood directly from the CDC. This one is green for an amazing reason"
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "hazmat_hood_green"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')


/obj/item/clothing/head/bio_hood/cdc/military
	name = "military biological containment hood"
	desc = "A biological containment hood directly from the CDC for military use. This one is a better green for a even better reason. This one seems particulary better protected"
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "hazmat_hood_military"
	armor_type = /datum/armor/bio_suit_military
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/datum/armor/bio_suit_cdc
	melee = 40//Big ass suit
	bullet = 30
	laser = 25
	energy = 35
	bomb = 10
	bio = 100
	fire = 80//You know those zombies in left for dead 2 in the hazmat suits that are on fire taking no damage. Yeah that, also fire armor funny
	acid = 100

/datum/armor/bio_suit_military
	melee = 60//Big ass suit
	bullet = 60
	laser = 25
	energy = 65
	bomb = 30
	bio = 100
	fire = 10//You know those zombies in left for dead 2 in the hazmat suits that are on fire taking no damage. Yeah that, also fire armor funny
	acid = 100

/datum/armor/bike_helmet
	melee = 30
	bullet = 20
	laser = 20
	energy = 20
	bomb = 20
	fire = 10
	acid = 30
	wound = 25

/obj/item/clothing/head/vampire/bikehelmet/white
	name = "white bike helmet"
	desc = "A white helmet.. Deja Vu?.. "
	icon_state = "white_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/yellow
	name = "yellow bike helmet"
	desc = "A yellow helmet.. Deja Vu?.. "
	icon_state = "yellow_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/red
	name = "red bike helmet"
	desc = "A red helmet.. Deja Vu?.. "
	icon_state = "red_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/blue
	name = "blue bike helmet"
	desc = "A blue helmet.. Deja Vu?.. "
	icon_state = "blue_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/raceblue
	name = "blue race helmet"
	desc = "A blue race helmet.. Deja Vu?.. "
	icon_state = "blue_racehelmet"

/obj/item/clothing/head/vampire/bikehelmet/racewhite
	name = "white race helmet"
	desc = "A white race helmet.. Deja Vu?.. "
	icon_state = "white_racehelmet"

/datum/armor/eod_helmet
	melee = 55
	bullet = 55
