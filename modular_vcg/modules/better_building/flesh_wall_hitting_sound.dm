// Crimson Grid add - Flesh wall meat attacksas sounds

/obj/structure/fleshwall/attacked_by(obj/item/attacking_item, mob/living/user, list/modifiers, list/attack_modifiers)
	. = ..()

	var/list/sharp_weapons_sounds = list(
		'sound/effects/wounds/blood1.ogg',
		'sound/effects/wounds/crackandbleed.ogg',
		'sound/effects/wounds/pierce1.ogg',
	)

	var/list/blunt_weapons_sounds = list(
		'sound/effects/wounds/crack2.ogg',
		'sound/effects/blob/attackblob.ogg',
	)

	if(attacking_item && attacking_item.get_sharpness() && attacking_item.damtype == BRUTE)
		playsound(src, pick(sharp_weapons_sounds), 50, TRUE)
	else // Blunt weapons's sounds
		playsound(src, pick(blunt_weapons_sounds), 50, TRUE)


/obj/structure/fleshwall/play_attack_sound(damage_amount, damage_type, damage_flag)
	switch(damage_type)
		if(BURN)
			if(prob(50))
				playsound(src, 'sound/effects/wounds/sizzle2.ogg', 50, TRUE)
			else
				playsound(src, 'sound/effects/wounds/sizzle1.ogg', 50, TRUE)
