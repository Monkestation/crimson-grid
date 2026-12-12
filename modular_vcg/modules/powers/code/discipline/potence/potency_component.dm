/datum/component/windows_destruction
	dupe_mode = COMPONENT_DUPE_HIGHLANDER

/datum/component/windows_destruction/Initialize()
	if (!ismoB(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/proficient_miner/RegisterWithParent()
	RegisterSignal()

/datum/component/proficient_miner/UnregisterFromParent()
	UnregisterSignal()

/datum/component/windows_destruction/proc/on_unarmed_attack()
	SIGNAL_HANDLER

	if(istype(target, /obj/structure/window) || istype(target, /obj/structure/grille))
		target.atom_destruction("potency 5")
	return NONE
