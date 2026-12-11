/obj/item/chainsaw/vamp
	force_on = 3 LETHAL_TTRPG_DAMAGE

/obj/item/knife/vamp
	throwforce = 1 LETHAL_TTRPG_DAMAGE
	embed_type = /datum/embedding/combat_knife/weak

/obj/item/claymore/machete
	force = 1.5 LETHAL_TTRPG_DAMAGE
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

/obj/item/claymore/vengeful_maw // Crimson Grid Addition - A Bloody Tlacique Haven Sword Inspired on Aztec Weapons
	name = "Vengeful Maw"
	desc = "An archaic weapon, created using the bones of dead Garou, this dreadful weapon has a insatiable thirst, drinking from anything it can."
	icon = 'modular_vcg/modules/weapons/icons/weapons.dmi'
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/worn_melee.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	icon_state = "vengeful_maw"
	inhand_icon_state = "vengeful_maw"

	attack_verb_continuous = list("shred", "rip", "ravage")
	attack_verb_simple = list("shred", "rip", "ravage")
	force = 3 LETHAL_TTRPG_DAMAGE
	wound_bonus = 2
	sharpness = SHARP_EDGED
	w_class = WEIGHT_CLASS_BULKY
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_BELT
	resistance_flags = FIRE_PROOF
	attack_speed = CLICK_CD_SLOW

/obj/item/claymore/vengeful_maw/afterattack(atom/target, mob/user, list/modifiers, list/attack_modifiers)
	. = ..()
	if(!isliving(target) || !isliving(user))
		return
	var/mob/living/victim = target
	var/mob/living/wielder = user
	if(victim.bloodpool <= 0)
		to_chat(wielder, span_warning("The maw tries to drink, but winces at the lack of blood from [victim]."))
		return
	victim.adjust_blood_pool(-1)
	wielder.adjust_blood_pool(0.4)
	to_chat(wielder, span_notice("The maw drinks from [victim], and you feel the blood flow into you."))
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

/obj/item/sledgehammer/vamp/add_deep_lore()
	AddElement(/datum/element/examine_lore, \
		lore = "This tool seems to be sold and promoted by the salesman at Westfield Mall \
		that also sells scooters." \
	)
/datum/crafting_recipe/torch
	name = "Torch"
	time = 50
	reqs = list(/obj/item/stack/sheet/mineral/wood = 5, /obj/item/stack/sheet/mineral/coal = 1)
	result = /obj/item/flashlight/flare/torch
	crafting_flags = CRAFT_SKIP_MATERIALS_PARITY
	category = CAT_WEAPON_MELEE
	skill_required_for_use = STAT_CRAFTS
	skill_dots_minimum = 2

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
