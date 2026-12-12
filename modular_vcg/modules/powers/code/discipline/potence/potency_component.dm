/datum/component/windows_destruction
	dupe_mode = COMPONENT_DUPE_HIGHLANDER

/datum/component/windows_destruction/Initialize()
	if (!ismob(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/windows_destruction/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_EARLY_UNARMED_ATTACK, PROC_REF(on_unarmed_attack))

/datum/component/windows_destruction/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_LIVING_EARLY_UNARMED_ATTACK)

/datum/component/windows_destruction/proc/on_unarmed_attack(mob/living/potencer, atom/target, proximity, modifiers)
	SIGNAL_HANDLER

	if(!proximity)
		return

	if(!potencer.can_unarmed_attack())
		return COMPONENT_SKIP_ATTACK

	if(QDELETED(target) || (target.resistance_flags & INDESTRUCTIBLE))
		return NONE

	if(istype(target, /obj/structure/window) || istype(target, /obj/structure/grille))
		target.atom_destruction("potency 5")
	return NONE
