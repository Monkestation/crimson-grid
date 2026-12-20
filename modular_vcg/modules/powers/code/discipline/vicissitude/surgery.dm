/datum/surgery_operation/limb/vicissitude
	abstract_type = /datum/surgery_operation/limb/vicissitude
	implements = list(/obj/item/stack/sheet/meat = 1)
	operation_flags = OPERATION_AFFECTS_MOOD | OPERATION_NOTABLE | OPERATION_MORBID | OPERATION_LOCKED
	required_bodytype = ~BODYTYPE_ROBOTIC
	time = 69 SECONDS
	var/datum/status_effect/status_effect_gained
	var/meat_needed = 1

/datum/surgery_operation/limb/vicissitude/get_default_radial_image()
	return image(/obj/item/stack/sheet/meat)

/datum/surgery_operation/limb/vicissitude/state_check(obj/item/bodypart/limb)
	if(status_effect_gained && limb.owner.has_status_effect(status_effect_gained))
		return FALSE
	return TRUE

/datum/surgery_operation/limb/vicissitude/tool_check(obj/item/tool)
	var/obj/item/stack/tool_stack = tool
	return tool_stack.amount >= meat_needed

/datum/surgery_operation/limb/vicissitude/on_success(obj/item/bodypart/limb, mob/living/surgeon, tool, list/operation_args)
	if(status_effect_gained)
		limb.owner.apply_status_effect(status_effect_gained)
	var/obj/item/stack/tool_stack = tool
	tool_stack.use(meat_needed - 1)

/datum/surgery_operation/limb/vicissitude/reinforced
	name = "reinforce body"
	desc = {"Reinforce the body with more meat and mass, reducing physical trauma
	at the cost of mobility and increased weakness to fire"}
	status_effect_gained = /datum/status_effect/bioware/body/reinforced
	meat_needed = 50

/datum/movespeed_modifier/reinforced_body
	multiplicative_slowdown = 0.15

/datum/status_effect/bioware/body/reinforced/bioware_gained()
	MODIFY_PHYSIOLOGY(owner, BRUTE, 0.75)
	MODIFY_PHYSIOLOGY(owner, BURN, 1.5)
	owner.add_movespeed_modifier(/datum/movespeed_modifier/reinforced_body)

/datum/status_effect/bioware/body/reinforced/bioware_lost()
	MODIFY_PHYSIOLOGY(owner, BRUTE, 1/0.75)
	MODIFY_PHYSIOLOGY(owner, BURN, 1/1.5)
	owner.remove_movespeed_modifier(/datum/movespeed_modifier/reinforced_body)
