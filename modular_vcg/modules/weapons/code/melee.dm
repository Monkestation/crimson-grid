/obj/item/chainsaw/vamp
	force_on = 3 LETHAL_TTRPG_DAMAGE

/obj/item/knife/vamp
	throwforce = 1 LETHAL_TTRPG_DAMAGE
	embed_type = /datum/embedding/combat_knife/weak

/obj/item/claymore/machete
	force = 1.5 LETHAL_TTRPG_DAMAGE
	armour_penetration = 15
	block_chance = 15
	throwforce = 1 LETHAL_TTRPG_DAMAGE
	embed_type = /datum/embedding/combat_knife/weak

/obj/item/melee/vamp/tire
	force = 1 LETHAL_TTRPG_DAMAGE

/obj/item/fireaxe/vamp
	force_wielded = 2 LETHAL_TTRPG_DAMAGE
	block_chance = 15

/obj/item/darkpack/spear
	force = 2 LETHAL_TTRPG_DAMAGE
	reach = 2
	throwforce = 2 LETHAL_TTRPG_DAMAGE 	// WTA pg. 302
	throw_speed = 4
	embed_type = /datum/embedding/spear
	wound_bonus = 15

/obj/item/sheriffblade/vamp
	name = "sheriff's special"
	desc = "A sword that was brought by the Sheriff from parts unknown. An odd but efficient design to say the least."
	icon = 'modular_vcg/modules/weapons/icons/weapons64x32.dmi'
	icon_state = "sheriffblade0"
	base_icon_state = "sheriffblade"
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/worn_melee.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_BELT
	sharpness = SHARP_EDGED
	/// How much damage to do unwielded
	var/force_unwielded = 0
	/// How much damage to do wielded
	var/force_wielded = 0

	force_unwielded = 2 LETHAL_TTRPG_DAMAGE // Dual wield if u want smth good.
	force_wielded = 5 TTRPG_DAMAGE
	attack_difficulty = 7
	armour_penetration = 50 // Normally 75 pen, that pens army armor. Instead, 50. Pens bullet proof.
	w_class = WEIGHT_CLASS_BULKY
	block_chance = 45
	attack_verb_continuous = list("slashes", "cuts")
	attack_verb_simple = list("slash", "cut")
	hitsound = 'sound/items/weapons/rapierhit.ogg'
	wound_bonus = 5

	pixel_w = -8
	custom_price = 3750 // Sheriff's either dead or stupid.

/obj/item/sheriffblade/vamp/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/two_handed, force_unwielded=force_unwielded, force_wielded=force_wielded, update_icon_state = TRUE)

/obj/item/fireaxe/update_icon_state()
	icon_state = "[base_icon_state]0"
	return ..()

/obj/item/fireaxe/vamp/battle
	name = "battle axe"
	desc = "For going medieval on someone. A beastly war axe with two heads!"
	icon = 'modular_vcg/modules/weapons/icons/weapons.dmi'
	icon_state = "battleaxe0"
	inhand_icon_state = null
	base_icon_state = "battleaxe"
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/worn_melee.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_BELT // Should really be suit storage
	w_class = WEIGHT_CLASS_BULKY
	// WTA pg. 302
	force_unwielded = 2 TTRPG_DAMAGE
	force_wielded = 2.5 LETHAL_TTRPG_DAMAGE
	block_chance = 10
	attack_speed = 9
	attack_difficulty = 7

	pixel_w = -8
	custom_price = 2250  // credit to Infared Baron for the sprite

/obj/item/sledgehammer/vamp
	name = "sledgehammer"
	desc = "A large two handed tool with a huge hammer head on top used for demolition."
	icon = 'modular_vcg/modules/weapons/icons/weapons.dmi'
	icon_state = "sledgehammer0"
	base_icon_state = "sledgehammer"
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/worn_melee.dmi'
	worn_icon_state = "sledgehammer0"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	force = 1.5 LETHAL_TTRPG_DAMAGE
	force_wielded = 2 LETHAL_TTRPG_DAMAGE
	attack_difficulty = 7
	custom_price = 750  // credit to Infared Baron for the sprite

/obj/item/sledgehammer/vamp/slam_wall(turf/closed/wall/wall, mob/living/user)
	return FALSE

/obj/item/sledgehammer/vamp/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore = "This tool seems to be sold and promoted by the salesman at Westfield Mall \
		that also sells scooters." \
	)

/obj/item/flashlight/flare/torch/attack_self(mob/user)
	. = ..()
	if(light_on && isliving(user))
		var/mob/living/lighter = user
		lighter.trigger_rotschreck(src, 5)

/obj/item/flashlight/flare/torch/afterattack(atom/target, mob/user, click_parameters)
	. = ..()
	if(isliving(target) && get_temperature() && prob(25))
		var/mob/living/victim = target
		victim.adjust_fire_stacks(1)
		fuel -= 1 MINUTES

/obj/item/melee/baseball_bat/vamp/spiked
	name = "spiked baseball bat"
	desc = "A baseball bat with a few nails hammered into it. It looks like it could do some serious damage. The weapon of a madman."
	icon = 'modular_vcg/modules/weapons/icons/weapons.dmi'
	icon_state = "nailbat"
	inhand_icon_state = "nailbat"
	worn_icon_state = "nailbat"
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/worn_melee.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	force = 2 LETHAL_TTRPG_DAMAGE
	sharpness = SHARP_POINTY

/obj/item/knife/vamp/hunting
	name = "hunting knife"
	desc = "A somewhat larger than normal knife. Mainly used to cut dead animals."
	icon = 'modular_vcg/modules/weapons/icons/weapons.dmi'
	icon_state = "hunting_knife"
	inhand_icon_state = "hunting_knife"
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	custom_price = 300
	force = 1.5 LETHAL_TTRPG_DAMAGE

// TG Weapon Changes Cause i wanna use these

/obj/item/vorpalscythe
	force = 3 LETHAL_TTRPG_DAMAGE

/obj/item/cursed_katana
	force = 2 LETHAL_TTRPG_DAMAGE

/obj/item/cultivator/rake/pitchfork/vamp
	icon = 'modular_vcg/modules/weapons/icons/weapons48x32.dmi'
	icon_state = "pitchfork"
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/worn_melee.dmi'
	worn_icon_state = "pitchfork"
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_BELT
	force = 1.5 LETHAL_TTRPG_DAMAGE
	reach = 2
	custom_price = 350 // credit to atp for sprite

// Melee Selling Base Values Table - Use and maintain this for future nerfs/balances for economy for weapons - START

/obj/item/katana/vamp
	custom_price = 1550

/obj/item/storage/belt/sheath/vamp
	custom_price = 1600

/obj/item/storage/belt/sheath/vamp/sabre
	custom_price = 1700

/obj/item/storage/belt/sheath/vamp/sword
	custom_price = 1650

/obj/item/claymore/longsword/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 250, "longsword", FALSE)

/obj/item/chainsaw/vamp/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 400, "chainsaw", FALSE)

/obj/item/melee/sabre/vamp/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 250, "sabre", FALSE)

/obj/item/melee/sabre/rapier/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 300, "rapier", FALSE)

/obj/item/darkpack/spear/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 150, "spear", FALSE)

/obj/item/sledgehammer/vamp/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 200, "sledgehammer", FALSE)

/obj/item/fireaxe/vamp/battle/Initialize(mapload)
	. = ..()
	AddComponent(/datum/component/selling, 250, "battle axe", FALSE)

// Melee Selling Base Values Table - Use and maintain this for future nerfs/balances for economy for weapons - END
