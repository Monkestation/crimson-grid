/obj/item/gun/ballistic/automatic/darkpack
	recoil = 3

/obj/item/gun/ballistic/automatic/pistol/darkpack
	recoil = 2

/obj/item/gun/ballistic/revolver/darkpack
	recoil = 2

// Revolvers
/obj/item/gun/ballistic/revolver/darkpack/snub
	recoil = 1

// Pistols
/obj/item/gun/ballistic/automatic/pistol/darkpack/deagle
	recoil = 2

/obj/item/gun/ballistic/automatic/pistol/darkpack/deagle/c50
	recoil = 3

/obj/item/gun/ballistic/automatic/pistol/darkpack/glock21
	recoil = 2

// SMGs
/obj/item/gun/ballistic/automatic/darkpack/uzi
	recoil = 3

/obj/item/gun/ballistic/automatic/darkpack/mp5
	recoil = 2

/obj/item/gun/ballistic/automatic/darkpack/mac10
	name = "\improper Braddock 9mm"
	recoil = 4

/obj/item/gun/ballistic/automatic/darkpack/mac10/super
	recoil = 3

/obj/item/gun/ballistic/automatic/darkpack/mp7
	recoil = 1

// Rifles
/obj/item/gun/ballistic/automatic/darkpack/ar15
	recoil = 3

/obj/item/gun/ballistic/automatic/darkpack/fal
	recoil = 3

/obj/item/gun/ballistic/automatic/darkpack/huntrifle
	recoil = 1

/obj/item/gun/ballistic/automatic/darkpack/huntrifle/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/scope, range_modifier = 1.5)

/obj/item/gun/ballistic/automatic/darkpack/ak74
	recoil = 3

/obj/item/gun/ballistic/automatic/darkpack/ak74/sawn
	recoil = 4

/obj/item/gun/ballistic/automatic/darkpack/aug
	recoil = 3

/obj/item/gun/ballistic/automatic/darkpack/aug/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/scope, range_modifier = 1.2)

/obj/item/gun/ballistic/automatic/darkpack/thompson
	recoil = 3

/obj/item/gun/ballistic/rifle/darkpack/lever
	recoil = 1

/obj/item/gun/ballistic/automatic/darkpack/musket
	projectile_damage_multiplier = 1

/obj/item/gun/ballistic/automatic/darkpack/musket/sawn
	projectile_damage_multiplier = 0.75

// Sniper
/obj/item/gun/ballistic/automatic/darkpack/sniper
	recoil = 6
	item_flags = SLOWS_WHILE_IN_HAND
	slowdown = 1

/obj/item/gun/ballistic/automatic/darkpack/sniper/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/scope, range_modifier = 4)

/obj/item/gun/ballistic/automatic/darkpack/autosniper
	recoil = 4

/obj/item/gun/ballistic/automatic/darkpack/autosniper/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/scope, range_modifier = 4)

// Shotguns
/obj/item/gun/ballistic/shotgun/vampire
	recoil = 4

/obj/item/gun/ballistic/shotgun/vampire/sawnoff
	recoil = 6

/obj/item/gun/ballistic/shotgun/vampire/doublebarrel
	recoil = 3

/obj/item/gun/ballistic/automatic/darkpack/autoshotgun
	recoil = 4

/obj/item/gun/ballistic/shotgun/vamp_remington
	recoil = 4

/obj/item/gun/ballistic/shotgun/vamp_remington/sawnoff
	recoil = 6

// Magazine Modifications

/obj/item/ammo_box/magazine/darkpack556/hunt
	name = "rifle magazine (7.62x51mm)"
	caliber = CALIBER_762NATO
	ammo_type = /obj/item/ammo_casing/vampire/c762x51mm
	max_ammo = 8

/obj/item/ammo_box/magazine/darkpack45smg
	name = "9mm SMG magazine"
	ammo_type = /obj/item/ammo_casing/vampire/c9mm
	caliber = CALIBER_9MMPARA

/obj/item/ammo_box/magazine/internal/spas12
	name = "Governator internal magazine"
	ammo_type = /obj/item/ammo_casing/vampire/c12g
	caliber = CALIBER_12G
	//multiload = FALSE
	max_ammo = 8
	masquerade_violating = FALSE

/obj/item/ammo_box/magazine/internal/spas12/stedos
	name = "Governator internal magazine with stended mags"
	ammo_type = /obj/item/ammo_casing/vampire/c12g
	caliber = CALIBER_12G
	//multiload = FALSE
	max_ammo = 10
	masquerade_violating = FALSE

/obj/item/gun/ballistic/shotgun/spas12
	name = "Governator 12"
	desc = "A true weapon from the governor himself. A short barreled stockless shotgun specially designed for use one handed. Perfect for the subtle terminator"
	icon = 'modular_vcg/modules/weapons/icons/guns.dmi'
	lefthand_file = 'modular_vcg/modules/weapons/icons/guns_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/guns_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/guns_on_mob.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/gun_onfloor.dmi')
	w_class = WEIGHT_CLASS_NORMAL
	icon_state = "gov121"
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_BELT
	inhand_icon_state = "gov121"
	worn_icon_state = "gov121"
	can_suppress = FALSE
	recoil = 7
	fire_delay = 4
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/spas12
	fire_sound = 'modular_darkpack/modules/weapons/sounds/1187.ogg'
	inhand_x_dimension = 32
	inhand_y_dimension = 32
	custom_price = 2000
	serial_type = "LF"

/obj/item/gun/ballistic/shotgun/spas12/shoot_live_shot(mob/living/user)
	..()
	rack()

/obj/item/gun/ballistic/shotgun/spas12/folding_stock
	name = "Governator 12 with folding stock"
	desc = "A shotgun personally chosen by the governator himself. This one features a folding stock making it adept at close quarters combat, while still maintaing a stock for longer ranged engagements"

	// Starts unfolded.
	w_class = WEIGHT_CLASS_BULKY
	recoil = 6
	icon_state = "gov122"
	inhand_icon_state = "gov122"
	worn_icon_state = "gov122"

	var/stock_folded = FALSE
	var/unfolded_recoil = 3
	var/folded_recoil = 6

/obj/item/gun/ballistic/shotgun/spas12/folding_stock/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/update_icon_updates_onmob)

/obj/item/gun/ballistic/shotgun/spas12/folding_stock/update_icon_state()
	. = ..()

	// gov123 is the folded-stock state; gov122 is unfolded.
	var/new_icon_state = stock_folded ? "gov123" : "gov122"
	icon_state = new_icon_state
	inhand_icon_state = new_icon_state
	worn_icon_state = new_icon_state

/obj/item/gun/ballistic/shotgun/spas12/folding_stock/click_alt(mob/user)
	if(!user?.is_holding(src))
		return CLICK_ACTION_BLOCKING

	if(!do_after(user, 1 SECONDS, target = src))
		return CLICK_ACTION_BLOCKING

	stock_folded = !stock_folded
	w_class = stock_folded ? WEIGHT_CLASS_NORMAL : WEIGHT_CLASS_BULKY
	recoil = stock_folded ? folded_recoil : unfolded_recoil

	update_appearance()
	balloon_alert_to_viewers("[stock_folded ? "folded" : "unfolded"] stock")
	return CLICK_ACTION_SUCCESS


/obj/item/gun/ballistic/shotgun/spas12/fullstock
	name = "Governator 12 with extended mags"
	desc = "A true weapon from the governor himself. Designed for longer ranged shooting with a extended magazine capacity and full stock"
	recoil = 3
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/spas12/stedos
	custom_price = 2500//Premium pricing
	icon_state = "gov124"

/obj/item/gun/ballistic/automatic/darkpack/ar15/auto
	name = "Goverment Serviced CAR-15"
	desc = "The black sexy assault rifle, designated 'CAR-15'. This one is a fully automatic government only variant."
	burst_size = 1
	var/rof = 0.25 SECONDS
	actions_types = list()

/obj/item/gun/ballistic/automatic/darkpack/ar15/auto/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/automatic_fire, rof)

/obj/item/ammo_box/magazine/darkpack556/ap
	name = "carbine magazine (5.56mm AP)"
	ammo_type = /obj/item/ammo_casing/vampire/c556mm/ap

// credit to Infared Baron for the gun and mag sprites below

/obj/item/ammo_box/magazine/darkpack556/civ
	name = "civilian carbine magazine (5.56mm)"
	icon = 'modular_vcg/modules/weapons/icons/ammo.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/ammo_onfloor.dmi')
	icon_state = "civar15"
	max_ammo = 20
	multiple_sprites = AMMO_BOX_FULL_EMPTY

/obj/item/gun/ballistic/automatic/darkpack/ar15/civ
	name = "Civilian Legal CAR-15"
	desc = "A civilian-legal CAR-15, the wooden furnishings makes it look less threatening."
	burst_size = 1
	spawn_magazine_type = /obj/item/ammo_box/magazine/darkpack556/civ
	icon = 'modular_vcg/modules/weapons/icons/guns40x32.dmi'
	lefthand_file = 'modular_vcg/modules/weapons/icons/guns_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/guns_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/guns_on_mob.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/gun_onfloor.dmi')
	icon_state = "civar15"
	inhand_icon_state = "civar15"
	worn_icon_state = "civar15"
	burst_fire_selection = FALSE
	custom_price = 2000
	actions_types = list()

/obj/item/ammo_box/magazine/internal/vampire/bolt_action
	name = "bolt action internal magazine"
	ammo_type = /obj/item/ammo_casing/vampire/c762x51mm
	caliber = CALIBER_762NATO
	max_ammo = 5

/obj/item/gun/ballistic/rifle/darkpack/bolt_action
	name = "Jamie Sue"
	desc = "A popular and ubiquitous bolt action hunting rifle."
	icon = 'modular_vcg/modules/weapons/icons/guns40x32.dmi'
	lefthand_file = 'modular_vcg/modules/weapons/icons/guns_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/guns_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/guns_on_mob.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/gun_onfloor.dmi')
	icon_state = "jaime"
	inhand_icon_state = "jaime"
	worn_icon_state = "jaime"
	w_class = WEIGHT_CLASS_BULKY
	weapon_weight = WEAPON_MEDIUM
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/vampire/bolt_action
	bolt_wording = "bolt"
	need_bolt_lock_to_interact = TRUE
	bolt_type = BOLT_TYPE_LOCKING
	semi_auto = FALSE
	internal_magazine = TRUE
	fire_sound = 'modular_darkpack/modules/deprecated/sounds/sniper.ogg'
	vary_fire_sound = FALSE
	rack_sound = 'sound/items/weapons/gun/rifle/bolt_out.ogg'
	bolt_drop_sound = 'sound/items/weapons/gun/rifle/bolt_in.ogg'
	tac_reloads = FALSE
	recoil = 3
	fire_delay = 1
	burst_size = 1
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_BELT
	projectile_damage_multiplier = 1.1
	masquerade_violating = FALSE
	custom_price = 1500
	serial_type = "JS"

/obj/item/gun/ballistic/revolver/darkpack/hunting
	name = "hunting revolver"
	desc = "A huge revolver taking in 12 gauge rounds, has issues with extreme recoil, inaccuracy, and underwhelming ballistics, good luck hunting."
	icon = 'modular_vcg/modules/weapons/icons/guns40x32.dmi'
	lefthand_file = 'modular_vcg/modules/weapons/icons/guns_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/guns_righthand.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/gun_onfloor.dmi')
	icon_state = "huntingrev"
	inhand_icon_state = "huntingrev"
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/cylinder/hunting
	w_class = WEIGHT_CLASS_NORMAL
	weapon_weight = WEAPON_MEDIUM
	fire_delay = 3
	fire_sound_volume = 100
	projectile_damage_multiplier = 0.75
	spread = 5
	recoil = 6
	custom_price = 1300
	serial_type = "HR"
	burst_fire_selection = FALSE

/obj/item/ammo_box/magazine/internal/cylinder/hunting
	ammo_type = /obj/item/ammo_casing/vampire/c12g
	caliber = CALIBER_12G
	max_ammo = 5

/obj/item/gun/ballistic/rifle/darkpack/broomhandle
	name = "Broomhandle"
	desc = "A .45 ACP handgun that uses a internal magazine."
	icon = 'modular_vcg/modules/weapons/icons/guns40x32.dmi'
	lefthand_file = 'modular_vcg/modules/weapons/icons/guns_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/guns_righthand.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/gun_onfloor.dmi')
	icon_state = "boxpistol"
	inhand_icon_state = "boxpistol"
	w_class = WEIGHT_CLASS_SMALL
	weapon_weight = WEAPON_LIGHT
	accepted_magazine_type = /obj/item/ammo_box/magazine/internal/broomhandle
	need_bolt_lock_to_interact = TRUE
	semi_auto = TRUE
	internal_magazine = TRUE
	fire_sound = 'modular_darkpack/modules/weapons/sounds/m1911.ogg'
	load_sound = 'sound/items/weapons/gun/shotgun/insert_shell.ogg'
	vary_fire_sound = FALSE
	fire_sound_volume = 100
	rack_sound = 'sound/items/weapons/gun/pistol/rack_small.ogg'
	lock_back_sound = 'sound/items/weapons/gun/pistol/lock_small.ogg'
	bolt_drop_sound = 'sound/items/weapons/gun/pistol/drop_small.ogg'
	serial_type = "BP"
	burst_fire_selection = FALSE

/obj/item/ammo_box/magazine/internal/broomhandle
	name = "Broomhandle internal magazine"
	ammo_type = /obj/item/ammo_casing/vampire/c45acp
	caliber = CALIBER_45ACP
	max_ammo = 15
	masquerade_violating = FALSE
