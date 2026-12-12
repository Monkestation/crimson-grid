/datum/component/windows_destruction
	dupe_mode = COMPONENT_DUPE_HIGHLANDER
	// whos got the power to beat the windows
	var/owner
	// we need to check the potency level
	var/datum/status_effect/potence/potence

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
	// check for Potency 5
	potence = potencer.has_status_effect(/datum/status_effect/potence)
	log_admin(potence)
	if(!potence || potence.level < 5)
		return NONE

	if(!potencer.can_unarmed_attack())
		return COMPONENT_SKIP_ATTACK

	if(QDELETED(target) || (target.resistance_flags & INDESTRUCTIBLE))
		return NONE
	// ITS CHECKING IF USER HAS POTENCY OR NOT AT THE END                                         HERE
	if((istype(target, /obj/structure/window) || istype(target, /obj/structure/grille)) & (potencer.st_get_stat(STAT_STRENGTH) >= 8))
		log_admin(potencer.st_get_stat(STAT_STRENGTH))
		target.atom_destruction("potency 5")
		playsound(potencer.loc, 'modular_darkpack/modules/powers/sounds/heavypunch.ogg', 50, TRUE)
		potencer.do_attack_animation(target, ATTACK_EFFECT_SMASH)
		potencer.changeNext_move(CLICK_CD_MELEE)
	return NONE
