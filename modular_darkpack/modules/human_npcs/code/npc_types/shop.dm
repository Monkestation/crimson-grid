/mob/living/carbon/human/npc/shop
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop

/mob/living/carbon/human/npc/bacotell
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/bacotell

/mob/living/carbon/human/npc/bubway
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/bubway

/mob/living/carbon/human/npc/garden
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/garden

/mob/living/carbon/human/npc/gummaguts
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/gummaguts

/mob/living/carbon/human/npc/gunstore
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/gunstore

/mob/living/carbon/human/npc/hardwarestore
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/hardwarestore

/mob/living/carbon/human/npc/campingstore
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/campingstore

/mob/living/carbon/human/npc/pharmacystore
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/pharmacystore

/mob/living/carbon/human/npc/police_armory_guy
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/police_armory_guy

/mob/living/carbon/human/npc/illegal
	standing_still = TRUE
	socialrole_type = /datum/socialrole/shop/illegal
	supernatural_knower = TRUE

/mob/living/carbon/human/npc/illegal/Initialize(mapload)
	. = ..()
	ai_controller?.set_blackboard_key(BB_HUMAN_ATTRIBUTE_RESPONSIBILITY, 0)
