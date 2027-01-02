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

datum/armor/bike_helmet/fake
	melee = 0
	bullet = 0
	laser = 0
	energy = 0
	bomb = 0
	fire = 0
	acid = 0
	wound = 0

/obj/item/clothing/head/vampire/bikehelmet/fake/white
	name = "white bike helmet"
	desc = "EZRIDE brand blue and white racing jacket. a tag on the back warns this is only imitation bike gear and waives responsibility in the event of a crash"
	icon_state = "white_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/fake/yellow
	name = "yellow bike helmet"
	desc = "EZRIDE brand blue and white racing jacket. a tag on the back warns this is only imitation bike gear and waives responsibility in the event of a crash"
	icon_state = "yellow_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/fake/red
	name = "red bike helmet"
	desc = "EZRIDE brand blue and white racing jacket. a tag on the back warns this is only imitation bike gear and waives responsibility in the event of a crash"
	icon_state = "red_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/fake/blue
	name = "blue bike helmet"
	desc = "EZRIDE brand blue and white racing jacket. a tag on the back warns this is only imitation bike gear and waives responsibility in the event of a crash"
	icon_state = "blue_bikehelmet"

/obj/item/clothing/head/vampire/bikehelmet/fake/raceblue
	name = "blue race helmet"
	desc = "EZRIDE brand blue and white racing jacket. a tag on the back warns this is only imitation bike gear and waives responsibility in the event of a crash"
	icon_state = "blue_racehelmet"

/obj/item/clothing/head/vampire/bikehelmet/fake/racewhite
	name = "white race helmet"
	desc = "EZRIDE brand blue and white racing jacket. a tag on the back warns this is only imitation bike gear and waives responsibility in the event of a crash"
	icon_state = "white_racehelmet"

/datum/armor/eod_helmet
	melee = 55
	bullet = 55

/obj/item/clothing/head/vampire/cervelliere
	name = "cervelliere"
	desc = "A mass produced steel helmet, corrosive resistant but not covering much. Will save you if you're lucky."
	armor_type = /datum/armor/cervelliere
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "cervelliere"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
	custom_price = 50

/datum/armor/cervelliere
	melee = 25
	bullet = 25
	bomb = 15
	fire = 15
	acid = 40
	wound = 15
