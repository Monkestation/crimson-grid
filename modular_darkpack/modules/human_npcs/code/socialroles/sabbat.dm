/mob/living/carbon/human/npc/sabbat
	faction = list(FACTION_SABBAT)
	supernatural_knower = TRUE

	var/list/possible_clan = list(
		/datum/subsplat/vampire_clan/toreador,
		/datum/subsplat/vampire_clan/brujah,
		/datum/subsplat/vampire_clan/malkavian,
		/datum/subsplat/vampire_clan/gangrel,
		/datum/subsplat/vampire_clan/gangrel/city
	)

/mob/living/carbon/human/npc/sabbat/Initialize(mapload)
	. = ..()
	make_kindred(generation = 12)
	set_clan(pick(possible_clan))

/mob/living/carbon/human/npc/sabbat/get_socialrole_type()
	return pick(/datum/socialrole/average/male, /datum/socialrole/average/female)


/mob/living/carbon/human/npc/sabbat/shovelhead
	name = "Shovelhead"
	ai_controller = /datum/ai_controller/npc/shovelhead

/mob/living/carbon/human/npc/sabbat/shovelhead/Initialize(mapload)
	. = ..()
	ADD_TRAIT(src, TRAIT_PERMANENT_FRENZY, INNATE_TRAIT)
	enter_frenzy_mode(source = "Shovelhead")

/mob/living/carbon/human/npc/sabbat/shovelhead/toreador
	possible_clan = list(/datum/subsplat/vampire_clan/toreador)
/mob/living/carbon/human/npc/sabbat/shovelhead/brujah
	possible_clan = list(/datum/subsplat/vampire_clan/brujah)
/mob/living/carbon/human/npc/sabbat/shovelhead/malkavian
	possible_clan = list(/datum/subsplat/vampire_clan/malkavian)
/mob/living/carbon/human/npc/sabbat/shovelhead/gangrel
	possible_clan = list(/datum/subsplat/vampire_clan/gangrel)
/mob/living/carbon/human/npc/sabbat/shovelhead/city_gangrel
	possible_clan = list(/datum/subsplat/vampire_clan/gangrel/city)
