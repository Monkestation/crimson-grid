/datum/component/windows_destruction
	dupe_mode = COMPONENT_DUPE_HIGHLANDER
	// whos got the power to beat the windows
	var/owner

/datum/component/windows_destruction/Initialize()
	if (!ismob(parent))
		return COMPONENT_INCOMPATIBLE

/datum/component/windows_destruction/RegisterWithParent()
	RegisterSignal(parent, COMSIG_LIVING_UNARMED_ATTACK, PROC_REF(on_unarmed_attack))

/datum/component/windows_destruction/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_LIVING_UNARMED_ATTACK)

/datum/component/windows_destruction/proc/on_unarmed_attack(mob/living/potencer, atom/target, proximity, modifiers)
	SIGNAL_HANDLER

	if(!proximity || LAZYACCESS(modifiers, RIGHT_CLICK))
		return

	if(!potencer.can_unarmed_attack())
		return COMPONENT_SKIP_ATTACK

	if(QDELETED(target) || (target.resistance_flags & INDESTRUCTIBLE))
		return NONE

	if(istype(target, /obj/structure/window) || istype(target, /obj/structure/grille))
		target.atom_destruction("potency 5")
		playsound(potencer.loc, 'modular_darkpack/modules/powers/sounds/heavypunch.ogg', 50, TRUE)
		potencer.do_attack_animation(target, ATTACK_EFFECT_SMASH)
		potencer.changeNext_move(CLICK_CD_MELEE)
	return NONE
