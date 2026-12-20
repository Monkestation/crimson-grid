/datum/quirk/darkpack/item_quirk/gun_license
	name = "Concealed Carry Permit"
	desc = "You have a permit to carry concealed firearms."
	ttrpg_sources = list(/datum/source_book/htr3/pg = 112)
	value = 2
	icon = FA_ICON_GUN

/datum/quirk/darkpack/item_quirk/gun_license/add_unique(client/client_source)
	var/mob/living/carbon/human/holder = astype(quirk_holder)
	var/obj/item/identification/carry_permit/permit = new(get_turf(holder))
	permit.link_human(holder)
	give_item_to_holder(
		permit,
		list(
			LOCATION_LPOCKET,
			LOCATION_RPOCKET,
			LOCATION_BACKPACK,
			LOCATION_HANDS,
		),
		flavour_text = "This is your concealed carry permit.",
		notify_player = TRUE,
	)
