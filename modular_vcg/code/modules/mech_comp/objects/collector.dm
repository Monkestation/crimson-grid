/obj/item/mcobject/collector
	name = "collector component"
	desc = "Interacts with a linked storage component by moving items on its turf into storage or taking everything out."

	icon = 'modular_vcg/icons/obj/mechcomp/goon_mechcomp.dmi'
	icon_state = "comp_flush"
	base_icon_state = "comp_flush"

	var/max_transfer = 15
	///the linked storage object for the collector
	var/obj/item/mcobject/messaging/storage/linked_storage

/obj/item/mcobject/collector/Initialize(mapload)
	. = ..()
	MC_ADD_INPUT("Deposit into Storage", deposit)
	MC_ADD_INPUT("Collect from Storage", collect)

/obj/item/mcobject/collector/Destroy(force)
	unset_linked_storage()
	return ..()

/obj/item/mcobject/collector/examine(mob/user)
	. = ..()
	. += span_notice("You can right-click with a multitool whilst having a storage component in your buffer to link it.")

/obj/item/mcobject/collector/multitool_act_secondary(mob/living/user, obj/item/tool)
	var/obj/item/mcobject/component_buffer = multitool_get_comp_buffer(tool)
	if(!istype(component_buffer, /obj/item/mcobject/messaging/storage) || QDELING(component_buffer))
		return
	linked_storage = component_buffer
	RegisterSignal(linked_storage, COMSIG_QDELETING, PROC_REF(unset_linked_storage))
	RegisterSignal(linked_storage, COMSIG_MOVABLE_SET_ANCHORED, PROC_REF(storage_anchored_change))
	balloon_alert(user, "successfully linked storage component")
	multitool_set_comp_buffer(tool, null)

/obj/item/mcobject/collector/proc/deposit(datum/mcmessage/input)
	if(!input || QDELETED(linked_storage))
		return
	var/count = 0
	for(var/obj/item/contained_item in src.loc)
		if(contained_item == src)
			continue
		if(contained_item.anchored)
			continue
		if(istype(contained_item, /obj/item/mcobject))
			continue

		if(count >= max_transfer)
			break
		if(linked_storage.attempt_insert(contained_item, src))
			count ++
	return TRUE

/obj/item/mcobject/collector/proc/collect(datum/mcmessage/input)
	if(!input || QDELETED(linked_storage))
		return
	linked_storage.atom_storage.remove_all(get_turf(src), FALSE)
	return TRUE

/obj/item/mcobject/collector/proc/unset_linked_storage(datum/source)
	SIGNAL_HANDLER
	if(isnull(linked_storage))
		return
	UnregisterSignal(linked_storage, list(COMSIG_QDELETING, COMSIG_MOVABLE_SET_ANCHORED))
	linked_storage = null

/obj/item/mcobject/collector/proc/storage_anchored_change(datum/source, anchorvalue)
	SIGNAL_HANDLER
	if(!anchorvalue)
		unset_linked_storage()

/obj/item/mcobject/collector/successful_animation()
	flick("[base_icon_state]1", src)
