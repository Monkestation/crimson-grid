/obj/item/clothing/suit/vampire/toggled
	var/toggle_noun = "zip"

/obj/item/clothing/suit/vampire/toggled/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/toggle_icon, toggle_noun)

/obj/item/clothing/suit/vampire/toggled/bomber_jacket
	name = "bomber jacket"
	desc = "A bomber jacket."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "fur1"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/suit/vampire/toggled/bomber_jacket/inverted
	name = "bomber jacket"
	desc = "A fancy bomber jacket."
	icon_state = "fur2"

/obj/item/clothing/suit/vampire/toggled/bomber_jacket/black
	name = "bomber jacket"
	desc = "A fancy bomber jacket."
	icon_state = "fur3"

/obj/item/clothing/suit/vampire/toggled/plain_jacket
	name = "plain brown jacket"
	desc = "A plain brown jacket."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "plain1"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/suit/vampire/toggled/plain_jacket/black
	name = "plain black jacket"
	desc = "A plain black jacket."
	icon_state = "plain2"

/obj/item/clothing/suit/vampire/toggled/plain_jacket/tan
	name = "plain tan jacket"
	desc = "A plain tan jacket."
	icon_state = "plain3"

/obj/item/clothing/suit/vampire/toggled/military_jacket
	name = "military jacket"
	desc = "A military jacket."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "m65"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')

/obj/item/clothing/suit/vampire/racing_jacket
	name = "Black and Yellow racing jacket"
	desc = "A black and yellow japanese racing jacket."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "blackyellow_racejacket"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
	armor_type = /datum/armor/racing_jacket
/obj/item/clothing/head/bio_hood/cdc
	name = "CDC biological containment hood"
	desc = "A biological containment hood directly from the CDC. Or the surplus store"
	armor_type = /datum/armor/bio_suit_cdc
	brand = "CDC"
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "cdc_hazmat_hood_blue"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
/obj/item/clothing/suit/bio_suit/cdc
	name = "CDC biological containment suit"
	desc = "A biological containment suit directly from the CDC. Or the surplus store"
	slowdown = 0.10//you do not need to be as slow as a knight while wearing this small bit of slow cause its bulky tho
	armor_type = /datum/armor/bio_suit_cdc
	body_parts_covered = CHEST|GROIN|LEGS|FEET|ARMS
	brand = "CDC"
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "cdc_hazmat_suit_blue"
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

/datum/armor/racing_jacket
	melee = 30
	bullet = 25
	laser = 5
	energy = 5
	bomb = 35
	fire = 35
	acid = 10
	wound = 35

/obj/item/clothing/suit/vampire/racing_jacket/blackblue
	name = "Black and Blue racing jacket"
	desc = "A black and blue japanese racing jacket."
	icon_state = "blackblue_racejacket"

/obj/item/clothing/suit/vampire/racing_jacket/whitered
	name = "White and Red racing jacket"
	desc = "A white and red japanese racing jacket."
	icon_state = "whitered_racejacket"

/obj/item/clothing/suit/vampire/racing_jacket/whiteyellow
	name = "White and Yellow racing jacket"
	desc = "A white and yellow japanese racing jacket."
	icon_state = "whiteyellow_racejacket"

/obj/item/clothing/suit/vampire/racing_jacket/bluewhite
	name = "Blue and White racing jacket"
	desc = "A blue and white japanese racing jacket."
	icon_state = "bluewhite_racejacket"

/obj/item/clothing/suit/vampire/racing_jacket/redwhite
	name = "Red and White racing jacket"
	desc = "A red and white japanese racing jacket."
	icon_state = "redwhite_racejacket"

// Knight Armor Changes

/obj/item/clothing/suit/armor/riot/knight
	slowdown = 0.5

/obj/item/clothing/suit/armor/riot/knight/yellow
	slowdown = 0.5

/obj/item/clothing/suit/armor/riot/knight/blue
	slowdown = 0.5

/obj/item/clothing/suit/armor/riot/knight/red
	slowdown = 0.5

/datum/armor/highly_protective_vest
	melee = 55
	bullet = 55

/datum/armor/eod_suit
	melee = 70
	bullet = 70

// NPS Ranger gear. Uses FBI vest sprites for closer match to Ranger vests and to visually distinguish them from police. FBI markings are on the icon not visible on the sprite. Potentially placeholder.

/obj/item/clothing/suit/vampire/vest/police/ranger
	name = "\improper NPS Ranger duty vest"
	icon_state = "fbivest"
	desc = "Lightweight, bulletproof vest with NPS Ranger markings, tailored for active duty."

/obj/item/clothing/suit/vampire/vest/police/sergeant/ranger
	name = "\improper NPS Lead Ranger duty vest"
	icon_state = "fbivest"
	desc = "Lightweight, bulletproof vest with NPS Ranger markings, tailored for active duty. This one has Lead Ranger insignia on it."

/obj/item/clothing/suit/vampire/vest/police/captain/ranger
	name = "\improper NPS Chief Ranger duty vest"
	icon_state = "fbivest"
	desc = "Composite bulletproof vest with NPS Ranger markings, tailored for improved protection. This one has Chief Ranger insignia on it."

// Police riot/tactical armor, inbetween of normal police vest and eod armor
/obj/item/clothing/suit/armor/riot/police
	name = "police tactical riot suit"
	desc = "A tactical riot suit made for the police, protects well against melee and even wildlife attacks but is very encumbering."
	icon = 'modular_vcg/modules/clothes/icons/clothing.dmi'
	worn_icon = 'modular_vcg/modules/clothes/icons/worn.dmi'
	icon_state = "riot"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/clothes/icons/clothing_onfloor.dmi')
	allowed = list(
		/obj/item/card/id,
		/obj/item/flashlight,
		/obj/item/melee/baton,
		/obj/item/restraints/handcuffs,
		/obj/item/gun/ballistic/shotgun/vampire,
		/obj/item/gun/ballistic/automatic/darkpack/autoshotgun
	)
	flags_inv = HIDEJUMPSUIT
	clothing_flags = THICKMATERIAL
	slowdown = 0.5
	w_class = WEIGHT_CLASS_BULKY
	armor_type = /datum/armor/riot_suit

/datum/armor/riot_suit
	melee = 75
	bullet = 50
	laser = 10
	energy = 10
	bomb = 55
	fire = 45
	acid = 10
	wound = 50
