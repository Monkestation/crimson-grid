// Protean 4 buffs
/mob/living/basic/pet/dog/wolf/protean
	maxHealth = 400
	health = 400
	melee_damage_lower = 40
	melee_damage_upper = 40
	melee_attack_cooldown = 8
	random_wolf_color = FALSE
	speed = -0.4
	basic_mob_flags = FLAMMABLE_MOB
	physiology = list(BURN = 2)

/mob/living/basic/pet/dog/wolf/protean/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/swing_attack)


/mob/living/basic/pet/dog/darkpack/protean
	melee_attack_cooldown = 8
	speed = -0.6
	random_dog_color = FALSE
	basic_mob_flags = FLAMMABLE_MOB
	physiology = list(BURN = 2)

/mob/living/basic/pet/dog/darkpack/protean/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/swing_attack)


/mob/living/basic/bear/vampire/protean
	maxHealth = 500
	health = 500
	melee_damage_lower = 60
	melee_damage_upper = 60
	melee_attack_cooldown = 10
	speed = -0.2
	slowed_by_drag = FALSE
	basic_mob_flags = FLAMMABLE_MOB
	physiology = list(BURN = 2)

/mob/living/basic/bear/vampire/protean/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/swing_attack)

// FLIGHT FORMS
/mob/living/basic/corvid/protean
	mob_size = MOB_SIZE_SMALL
	speed = -0.6
	basic_mob_flags = FLAMMABLE_MOB
	physiology = list(BURN = 2)

/mob/living/basic/pet/cat/protean
	name = "cat"
	desc = "Kitty!!"
	maxHealth = 300
	health = 300
	speed = -0.8
	melee_damage_lower = 10
	melee_damage_upper = 10
	melee_attack_cooldown = 4
	mob_size = MOB_SIZE_SMALL
	icon_state = "cat3"
	icon_living = "cat3"
	icon_dead = "cat3_dead"
	base_icon_state = "cat3"
	icon = 'modular_darkpack/master_files/icons/mobs/simple/pets.dmi'
	attack_verb_continuous = "claws"
	attack_verb_simple = "claw"
	attack_sound = 'sound/items/weapons/slash.ogg'
	attack_vis_effect = ATTACK_EFFECT_CLAW
	can_breed = FALSE
	basic_mob_flags = FLAMMABLE_MOB
	physiology = list(BURN = 2)

/mob/living/basic/pet/cat/protean/Initialize(mapload)
	. = ..()
	AddElement(/datum/element/swing_attack)
	AddComponent(/datum/component/jumper)

//Da floppa
/mob/living/basic/pet/cat/protean/floppa
	name = "\improper floppa cat"
	desc = "What a distinguished gentleman."
	icon_state = "floppa"
	icon_living = "floppa"
	icon_dead = "floppa_dead"
	base_icon_state = "floppa"
	icon = 'modular_vcg/modules/npc/icons/floppa.dmi'
	pixel_x = -8

//Tlacique Exclusive forms

/mob/living/basic/pet/cat/protean/jaguar
	name = "Jaguar"
	desc = "Fast Kitty!!"
	maxHealth = 400
	health = 400
	speed = -0.6
	melee_damage_lower = 60
	melee_damage_upper = 60
	melee_attack_cooldown = 8
	mob_size = MOB_SIZE_LARGE
	icon_state = "jaguar"
	icon_living = "jaguar"
	icon_dead = "jaguar_dead"
	base_icon_state = "jaguar"
	icon = 'modular_vcg/modules/npc/icons/jaguar.dmi'
	attack_verb_continuous = "claws"
	attack_verb_simple = "claw"
	attack_sound = 'sound/items/weapons/slash.ogg'
	attack_vis_effect = ATTACK_EFFECT_CLAW
	sharpness = TRUE
	can_breed = FALSE
	pixel_x = -16

/mob/living/basic/pet/cat/protean/puma
	name = "Puma"
	desc = "Sneaky Kitty!"
	maxHealth = 300
	health = 300
	speed = -0.4
	melee_damage_lower = 30
	melee_damage_upper = 30
	melee_attack_cooldown = 8
	mob_size = MOB_SIZE_LARGE
	icon_state = "puma"
	icon_living = "puma"
	icon_dead = "puma_dead"
	base_icon_state = "puma"
	icon = 'modular_vcg/modules/npc/icons/jaguar.dmi'
	attack_verb_continuous = "claws"
	attack_verb_simple = "claw"
	attack_sound = 'sound/items/weapons/slash.ogg'
	attack_vis_effect = ATTACK_EFFECT_CLAW
	sharpness = TRUE
	can_breed = FALSE
	pixel_x = -16

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form
	var/chosen_icon_state
	var/static/list/shape_colors = list(
		/mob/living/basic/pet/cat/protean = list(
			"brown" = "cat3",
			"white" = "cat4",
			"black" = "cat5",
			"gray" = "cat6",
			"blue" = "cat7",
			"tabby" = "cat8",
			"silver" = "cat9",
		),
		/mob/living/basic/pet/dog/wolf/protean = list(
			"black" = "wolf1",
			"gray" = "wolf2",
			"red" = "wolf3",
			"white" = "wolf4",
			"ginger" = "wolf5",
			"brown" = "wolf6",
		),
		/mob/living/basic/pet/dog/darkpack/protean = list(
			"ginger" = "dog1",
			"white" = "dog2",
			"black" = "dog3",
			"gray" = "dog4",
			"red" = "dog5",
			"olive" = "dog6",
		),
		/mob/living/basic/corvid/protean = list(
			"black" = "black",
			"brown" = "brown",
			"white" = "white",
			"green" = "green",
			"gray" = "gray",
			"red" = "red",
		),
	)

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form/Grant(mob/grant_to)
	. = ..()
	if(!ishuman(grant_to))
		return
	var/mob/living/carbon/human/grant_to_human = grant_to
	if(grant_to_human.is_clan(/datum/subsplat/vampire_clan/gangrel) || grant_to_human.is_clan(/datum/subsplat/vampire_clan/setite/tlacique)) // Host requested
		possible_shapes |= /mob/living/basic/pet/cat/protean
	if(grant_to_human.is_clan(/datum/subsplat/vampire_clan/setite/tlacique))
		possible_shapes -= list(
			/mob/living/basic/pet/dog/wolf/protean,
		)
		possible_shapes += list(
			/mob/living/basic/pet/cat/protean/jaguar,
			/mob/living/basic/pet/cat/protean/puma,
			/mob/living/basic/pet/cat/protean/floppa,
		)

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form/before_cast(mob/living/cast_on)
	if(shapeshift_type)
		return ..()

	. = ..()
	if(. & SPELL_CANCEL_CAST)
		shapeshift_type = null
		return

	var/list/colors = shape_colors[shapeshift_type]
	if(!colors)
		return

	var/atom/shape_path = shapeshift_type
	var/list/color_images = list()
	for(var/color_name in colors)
		color_images[color_name] = image(icon = initial(shape_path.icon), icon_state = colors[color_name])

	var/picked_color = show_radial_menu(
		cast_on,
		cast_on,
		color_images,
		custom_check = CALLBACK(src, PROC_REF(check_menu), cast_on),
		radius = 38,
		tooltips = TRUE,
	)
	if(!picked_color || QDELETED(src) || QDELETED(owner) || !can_cast_spell(feedback = FALSE))
		shapeshift_type = null
		return . | SPELL_CANCEL_CAST

	chosen_icon_state = colors[picked_color]

/datum/discipline_power/protean/shape_of_the_beast
	violates_masquerade = FALSE // do_shapeshift() sends it instead, so just opening the radial isn't a breach

/datum/discipline_power/protean/shape_of_the_beast/deactivate()
	deactivcation_violates_masquerade = !isnull(gangy_form.shapeshift_type)
	return ..()

/// Gives the animal/mist form the same languages the caster has.
/datum/action/cooldown/spell/shapeshift/gangrel/do_shapeshift(mob/living/caster)
	var/selected_language = caster.get_selected_language()
	. = ..()
	var/mob/living/new_shape = .
	if(!new_shape)
		return

	new_shape.remove_all_languages(LANGUAGE_ATOM) // so you can't dodge language barrier
	new_shape.copy_languages(caster)
	for(var/language, amount in caster.get_language_holder().best_mutual_languages)
		new_shape.grant_partial_language(language, amount, LANGUAGE_ATOM)
	new_shape.set_active_language(selected_language)

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form/do_shapeshift(mob/living/caster)
	SEND_SIGNAL(caster, COMSIG_MASQUERADE_VIOLATION)
	return ..()

/datum/action/cooldown/spell/shapeshift/gangrel/mist/do_shapeshift(mob/living/caster)
	SEND_SIGNAL(caster, COMSIG_MASQUERADE_VIOLATION)
	return ..()

/datum/action/cooldown/spell/shapeshift/gangrel/beast_form/create_shapeshift_mob(atom/loc)
	var/mob/living/basic/new_shape = ..()
	if(!chosen_icon_state)
		return new_shape

	new_shape.icon_living = chosen_icon_state
	if(istype(new_shape, /mob/living/basic/corvid))
		var/mob/living/basic/corvid/crow = new_shape
		crow.sprite_color = chosen_icon_state
		crow.icon_dead = chosen_icon_state
	else
		new_shape.icon_dead = "[chosen_icon_state]_dead"
	new_shape.update_appearance(UPDATE_ICON)
	return new_shape
