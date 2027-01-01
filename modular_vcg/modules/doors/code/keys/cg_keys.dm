// Crimson Grid Modularized File For Keys Subtypes

/obj/item/vamp/keys/hos
	name = "feathered keys"
	accesslocks = list(
		LOCKACCESS_HOS,
	)
	color = "#4979d9"

/obj/item/vamp/keys/hos_lead
	name = "plumed keys"
	accesslocks = list(
		LOCKACCESS_HOS,
		LOCKACCESS_HOS_LEAD,
	)
	color = "#263f70"

/obj/item/vamp/keys/mail_office
	name = "mail office keys"
	accesslocks = list(
		LOCKACCESS_MAIL,
	)
	color = "#c2b699"

/obj/item/vamp/keys/malkav
	name = "insane keys"
	accesslocks = list(
		LOCKACCESS_MALK,
		LOCKACCESS_CLINMALK, // shared access between clinic and malkavians - CG edit
	)
	color = "#8cc4ff"

/obj/item/vamp/keys/malkav/primogen
	name = "really insane keys"
	accesslocks = list(
		LOCKACCESS_MALK_PRIMOGEN,
		LOCKACCESS_MALK,
		LOCKACCESS_PRIMOGEN,
		LOCKACCESS_JAZZ_CLUB,
		LOCKACCESS_CAMARILLA,
		LOCKACCESS_JAZZ_CLUB_DELIVERY,
		LOCKACCESS_THEATRE,
		LOCKACCESS_CLINIC, // CRIMSON GRID EDIT - Part of the Clinic
		LOCKACCESS_CLINMALK, // shared access between clinic and malkavians - CG edit
		)

	color = "#2c92ff"

/obj/item/vamp/keys/clinic
	name = "clinic keys"
	accesslocks = list(
		LOCKACCESS_CLINIC,
		LOCKACCESS_CLINMALK, // shared access between clinic and malkavians - CG edit
	)

/obj/item/vamp/keys/clinics_director
	name = "clinic director keys"
	accesslocks = list(
		LOCKACCESS_CLINIC,
		LOCKACCESS_DIRECTOR,
		LOCKACCESS_MALK, // CRIMSON GRID EDIT - Access to the Ward
		LOCKACCESS_CLINMALK, // shared access between clinic and malkavians - CG edit
	)

/obj/item/vamp/keys/westfield
	name = "mall keys"
	accesslocks = list(
		LOCKACCESS_WEST,
	)

/obj/item/vamp/keys/westfield/tzim
	name = "skeleton keys"
	desc = "These keys seem to be made from some odd ivory material. Probably recycled plastic."
	accesslocks = list(
		LOCKACCESS_WEST,
		LOCKACCESS_WESTEVIL,
	)
	color = "#a39795"
