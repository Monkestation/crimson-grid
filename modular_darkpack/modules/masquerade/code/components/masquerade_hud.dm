//Component that adds an exclamation mark to things that have caused you to breach the masquerade.
/datum/component/masquerade_hud
	dupe_mode = COMPONENT_DUPE_ALLOWED
	/// The breach belongs to the character, even while they're disconnected.
	var/mob/masquerade_breacher
	var/image/new_masquerade_image

/datum/component/masquerade_hud/Initialize(mob/_masquerade_breacher)
	if(!_masquerade_breacher.client)
		return COMPONENT_INCOMPATIBLE

	masquerade_breacher = _masquerade_breacher

	RegisterSignal(parent, COMSIG_MASQUERADE_HUD_DELETE, PROC_REF(delete_myself))
	RegisterSignal(masquerade_breacher, COMSIG_QDELETING, TYPE_PROC_REF(/datum, selfdelete))
	RegisterSignal(masquerade_breacher, COMSIG_MOB_LOGIN, PROC_REF(create_masquerade_overlay))
	RegisterSignal(masquerade_breacher, COMSIG_MOB_LOGOUT, PROC_REF(remove_masquerade_overlay))

	create_masquerade_overlay()

/datum/component/masquerade_hud/proc/delete_myself(atom/source, mob/player_breacher)
	SIGNAL_HANDLER

	if(masquerade_breacher == player_breacher)
		qdel(src)

/datum/component/masquerade_hud/Destroy(force)
	UnregisterSignal(parent, COMSIG_MASQUERADE_HUD_DELETE)
	remove_masquerade_overlay()
	masquerade_breacher = null
	new_masquerade_image = null
	return ..()

/datum/component/masquerade_hud/proc/create_masquerade_overlay()
	SIGNAL_HANDLER

	var/atom/atom_parent = parent
	if(!new_masquerade_image)
		new_masquerade_image = image(icon = 'icons/obj/storage/closet.dmi', loc = atom_parent, icon_state = "cardboard_special", layer = ABOVE_ALL_MOB_LAYER, pixel_z = 32)
	add_image_to_client(new_masquerade_image, masquerade_breacher.client)

/datum/component/masquerade_hud/proc/remove_masquerade_overlay()
	SIGNAL_HANDLER
	remove_image_from_client(new_masquerade_image, masquerade_breacher?.canon_client)
