// Crimson Grid add - Flesh wall meat attacksas sounds

/obj/structure/fleshwall/attacked_by(obj/item/attacking_item, mob/living/user, list/modifiers, list/attack_modifiers)
	. = ..()
	if(attacking_item && attacking_item.get_sharpness())
		playsound(src, 'sound/effects/blob/attackblob.ogg', 50, TRUE)


/obj/structure/fleshwall/play_attack_sound(damage_amount, damage_type, damage_flag)
	switch(damage_type)
		if(BRUTE)
			if(prob(50))
				if(prob(50))
					playsound(src, 'sound/effects/wounds/blood1.ogg', 50, TRUE)
				else
					playsound(src, 'sound/effects/wounds/crackandbleed.ogg', 50, TRUE)
			else
				if(prob(50))
					playsound(src, 'sound/effects/wounds/pierce1.ogg', 50, TRUE)
				else
					playsound(src, 'sound/effects/blob/attackblob.ogg', 50, TRUE)
		if(BURN)
			if(prob(50))
				playsound(src, 'sound/effects/wounds/sizzle2.ogg', 50, TRUE)
			else
				playsound(src, 'sound/effects/wounds/sizzle1.ogg', 50, TRUE)
