/mob/living/carbon/human/npc/bandit
	socialrole_type = /datum/socialrole/bandit
	// CRIMSON EDIT ADDITION START - drug dealing
	drug_price = 0.5
	drug_purchase_limit = 2
	// CRIMSON EDIT ADDITION END - drug dealing

/mob/living/carbon/human/npc/bandit/Initialize(mapload)
	. = ..()
	st_set_stat(STAT_FIREARMS, rand(1, 2))
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_AGGRESSION, 50)
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY, 0)
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_CONFIDENCE, 75)

/mob/living/carbon/human/npc/rich
	bloodquality = BLOOD_QUALITY_HIGH
	// CRIMSON EDIT ADDITION START - drug dealing
	drug_price = 2 // the golden goose
	drug_purchase_limit = 4
	// CRIMSON EDIT ADDITION END - drug dealing

/mob/living/carbon/human/npc/rich/get_socialrole_type()
	. = ..()
	if(.)
		return . // Here so vars edits or subtypes can override default pick.
	return pick(/datum/socialrole/rich/male, /datum/socialrole/rich/female)


/mob/living/carbon/human/npc/average
	// CRIMSON EDIT ADDITION START - drug dealing
	drug_price = 0.75
	// CRIMSON EDIT ADDITION END - drug dealing

/mob/living/carbon/human/npc/average/get_socialrole_type()
	. = ..()
	if(.)
		return .
	return pick(/datum/socialrole/average/male, /datum/socialrole/average/female)

/mob/living/carbon/human/npc/average/standing
	standing_still = TRUE

/mob/living/carbon/human/npc/average/standing/incel
	socialrole_type = /datum/socialrole/average/male

/mob/living/carbon/human/npc/average/club
	standing_still = TRUE
	// CRIMSON EDIT ADDITION START - drug dealing
	drug_price = 2
	// CRIMSON EDIT ADDITION END - drug dealing

/mob/living/carbon/human/npc/average/club/get_socialrole_type()
	return pick(/datum/socialrole/average/male/clubbing, /datum/socialrole/average/female/clubbing)


/mob/living/carbon/human/npc/poor
	bloodquality = BLOOD_QUALITY_LOW
	// CRIMSON EDIT ADDITION START - drug dealing
	drug_price = 0.5
	drug_purchase_limit = 1
	drug_purchase_reset_time = 20 MINUTES
	// CRIMSON EDIT ADDITION END - drug dealing

/mob/living/carbon/human/npc/poor/Initialize(mapload)
	. = ..()
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_ENERGY, 15)

/mob/living/carbon/human/npc/poor/get_socialrole_type()
	. = ..()
	if(.)
		return .
	return pick(/datum/socialrole/poor/male, /datum/socialrole/poor/female)


/mob/living/carbon/human/npc/stripper
	standing_still = TRUE
	// CRIMSON EDIT ADDITION START - drug dealing
	drug_price = 2
	// CRIMSON EDIT ADDITION END - drug dealing

/mob/living/carbon/human/npc/stripper/get_socialrole_type()
	. = ..()
	if(.)
		return .
	if(prob(90))
		return /datum/socialrole/strip/female
	return /datum/socialrole/strip/male

/mob/living/carbon/human/npc/stripper/female
	socialrole_type = /datum/socialrole/strip/female

// Male hookers and blackjack
/mob/living/carbon/human/npc/stripper/male
	socialrole_type = /datum/socialrole/strip/male


/mob/living/carbon/human/npc/janitor
	socialrole_type = /datum/socialrole/janitor

/mob/living/carbon/human/npc/janitor/Initialize(mapload)
	. = ..()
	var/static/list/cleanable
	if(!cleanable)
		cleanable = typecacheof(list(
			/obj/effect/decal/cleanable/ants,
			/obj/effect/decal/cleanable/ash,
			/obj/effect/decal/cleanable/confetti,
			/obj/effect/decal/cleanable/dirt,
			/obj/effect/decal/cleanable/fuel_pool,
			/obj/effect/decal/cleanable/generic,
			/obj/effect/decal/cleanable/glitter,
			/obj/effect/decal/cleanable/greenglow,
			/obj/effect/decal/cleanable/insectguts,
			/obj/effect/decal/cleanable/molten_object,
			/obj/effect/decal/cleanable/blood/oil,
			/obj/effect/decal/cleanable/food,
			/obj/effect/decal/cleanable/blood/gibs/robot_debris,
			/obj/effect/decal/cleanable/shreds,
			/obj/effect/decal/cleanable/glass,
			/obj/effect/decal/cleanable/vomit,
			/obj/effect/decal/cleanable/wrapping,
			/obj/effect/decal/cleanable/blood,
		))
	ai_controller?.set_blackboard_key(BB_CLEANABLE_TARGETS, cleanable)

	// My hands are bars of soap c:
	AddComponent(/datum/component/cleaner, \
		base_cleaning_duration = 2 SECONDS, \
	)

/mob/living/carbon/human/npc/police
	socialrole_type = /datum/socialrole/police

/mob/living/carbon/human/npc/police/Initialize(mapload)
	. = ..()
	st_set_stat(STAT_FIREARMS, rand(1, 3))
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_AGGRESSION, rand(75, 100)) // Google 40% of Cops for more information.
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY, rand(75, 100))
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_CONFIDENCE, rand(75, 100))


/mob/living/carbon/human/npc/police/standing
	standing_still = TRUE


/mob/living/carbon/human/npc/guard
	standing_still = TRUE
	socialrole_type = /datum/socialrole/guard

/mob/living/carbon/human/npc/guard/Initialize(mapload)
	. = ..()
	st_set_stat(STAT_FIREARMS, rand(1, 2))
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_AGGRESSION, 50)
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_CONFIDENCE, 75)
