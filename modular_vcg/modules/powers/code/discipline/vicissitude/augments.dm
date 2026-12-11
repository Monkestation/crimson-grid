/obj/item/organ/cyberimp/arm/toolkit/tzimisce
	name = "armblade implant"
	desc = "A concealed serrated bone blade."
	icon_state = "armblade"
	icon = 'modular_vcg/modules/powers/code/discipline/vicissitude/icons/weapons.dmi'
	custom_materials = list(/datum/material/meat = SHEET_MATERIAL_AMOUNT * 30)
	organ_flags = ORGAN_ORGANIC
	aug_overlay = ""
	zone = BODY_ZONE_L_ARM
	slot = ORGAN_SLOT_LEFT_ARM_AUG
	extend_sound = 'modular_darkpack/modules/powers/sounds/vicissitude.ogg'
	retract_sound =  'modular_darkpack/modules/powers/sounds/vicissitude.ogg'

/obj/item/organ/cyberimp/arm/toolkit/tzimisce/get_init_items()
	return list(/obj/item/melee/vampirearms/tzimisce)

/obj/item/organ/cyberimp/chest/nutriment/tzimisce
	name = "Secondary Stomach"
	desc = "This secondary stomach is capable of highly efficient digestion of stored biomatter reserves."
	icon_state = "stomach-x"
	custom_materials = list(/datum/material/meat = SHEET_MATERIAL_AMOUNT * 15)
	organ_flags = ORGAN_ORGANIC
	hunger_threshold = NUTRITION_LEVEL_HUNGRY
	poison_amount = 0
	slot = ORGAN_SLOT_STOMACH_AID

/datum/crafting_recipe/tzi_cat
	name = "flesh feline"
	time = 50
	// use the tzi plush once it transfers consciousness
	reqs = list(/obj/item/stack/sheet/meat = 20, /obj/item/guts = 1, /obj/item/spine = 1, /obj/item/organ/brain = 1)
	result = /mob/living/basic/pet/cat/darkpack/tzi
	category = CAT_TZIMISCE
	skill_required_for_use = STAT_MEDICINE
	skill_dots_minimum = 3

/mob/living/basic/pet/cat/darkpack/tzi/on_craft_completion(list/components, datum/crafting_recipe/current_recipe, atom/crafter)
	. = ..()
	var/obj/item/organ/brain/candidate = locate(/obj/item/organ/brain) in contents
	if(isnull(candidate?.brainmob?.mind))
		return
	var/datum/mind/candidate_mind = candidate.brainmob.mind
	candidate_mind.transfer_to(src)
	candidate_mind.grab_ghost()
	var/default_name = initial(name)
	var/new_name = sanitize_name(reject_bad_text(tgui_input_text(src, "You are \the [src]. Would you like to change your name to something else?", "Name change", default_name, MAX_NAME_LEN)), cap_after_symbols = FALSE)
	if(new_name)
		to_chat(src, span_notice("Your name is now <b>[new_name]</b>!"))
		name = new_name
