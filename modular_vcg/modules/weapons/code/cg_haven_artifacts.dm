//Crimson Grid Addition:

//Crimson Grid Addition: A Brujah's Primogen Best Friend
/obj/item/melee/baseball_bat/vamp/lucille
	name = "Lucille"
	desc = "A sturdy baseball bat armed with barbed wire, nails, and it's somehow constantly dragging wind around it, as if rebellious forces feed it's swing."
	attack_verb_continuous = list("bludgeons", "bashes", "beats", "smacks", "destroys")
	attack_verb_simple = list("bludgeon", "bash", "beat", "smack", "destroy")
	w_class = WEIGHT_CLASS_BULKY	//TG parent bat is huge

	force = 3 TTRPG_DAMAGE
	attack_difficulty = 4 // Slightly better to swing with the winds guiding it
	wound_bonus = 2 // The rusted barbed wire really does SUCK to be hit with

	icon = 'modular_vcg/modules/weapons/icons/weapons.dmi'
	lefthand_file = 'modular_vcg/modules/weapons/icons/melee_lefthand.dmi'
	righthand_file = 'modular_vcg/modules/weapons/icons/melee_righthand.dmi'
	worn_icon = 'modular_vcg/modules/weapons/icons/worn_melee.dmi'
	ONFLOOR_ICON_HELPER('modular_vcg/modules/weapons/icons/weapons_onfloor.dmi')
	icon_state = "lucille"
	inhand_icon_state = "lucille"
	worn_icon_state = "lucille"
	slot_flags = ITEM_SLOT_BACK | ITEM_SLOT_BELT
	var/knockback_min = 2
	var/knockback_max = 4
	var/knockback_speed = 3
	var/crater_chance = 60

/obj/item/melee/baseball_bat/vamp/lucille/attack(mob/living/target, mob/living/user, list/modifiers, list/attack_modifiers)
	. = ..()
	if(. || QDELETED(target) || HAS_TRAIT(user, TRAIT_PACIFISM) || LAZYACCESS(attack_modifiers, DAMAGE_DONE) <= 1 TTRPG_DAMAGE)
		return
	target.throwing?.finalize(hit = FALSE)
	var/atom/throw_target = get_edge_target_turf(target, user.dir)
	user.visible_message(
		span_danger("[user]'s swing with [src] sends [target] flying!"),
	)
	playsound(get_turf(src), 'modular_darkpack/modules/powers/sounds/heavypunch.ogg', 50, TRUE)
	target.throw_at(throw_target, rand(knockback_min, knockback_max), knockback_speed, user, gentle = TRUE, callback = CALLBACK(src, PROC_REF(wall_crater), target, user.dir))

/obj/item/melee/baseball_bat/vamp/lucille/attack_atom(atom/attacked_atom, mob/living/user, list/modifiers, list/attack_modifiers)
	. = ..()
	if(. || !istype(attacked_atom, /obj/darkpack_car))
		return
	var/obj/darkpack_car/car = attacked_atom
	var/atom/throw_target = get_edge_target_turf(car, user.dir)
	playsound(get_turf(car), 'modular_darkpack/modules/cars/sounds/bump.ogg', 100, FALSE)
	log_combat(user, car, "batted")
	car.throw_at(throw_target, rand(knockback_min, knockback_max), knockback_speed, user, gentle = TRUE, callback = CALLBACK(src, PROC_REF(wall_crater), car, user.dir))

/obj/item/melee/baseball_bat/vamp/lucille/proc/wall_crater(atom/movable/thrown, throw_dir)
	if(!get_step(thrown, throw_dir)?.density)
		return
	if(!prob(crater_chance))
		return
	new /obj/effect/temp_visual/dir_setting/crack_effect(get_turf(thrown))
	playsound(get_turf(thrown), 'modular_darkpack/modules/jumping/sounds/jump_slam.ogg', 40, FALSE)
	if(ismob(thrown))
		shake_camera(thrown, 4, 3)
