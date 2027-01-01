/obj/item/smartphone/airplane
	name = "interphone"
	desc = "A crew phone wired to the other stations on the aircraft. Every other station is already in its contacts."
	ONFLOOR_ICON_HELPER(null)
	icon = 'modular_darkpack/modules/phones/icons/phone.dmi'
	base_icon_state = "phone_black"
	icon_state = "phone_black"
	anchored = TRUE
	opened = TRUE
	always_open = TRUE
	default_sim_card_type = /obj/item/sim_card/airplane
	/// Name the other interphones list this station under
	var/station = "Cabin"
	/// Fixed number, so the crew can dial a station from memory
	var/station_number = "1800000000"

/obj/item/smartphone/airplane/Initialize(mapload)
	. = ..()
	name = "[station] interphone"
	sim_card.phone_number = station_number
	SSphones.assigned_phone_numbers[sim_card] = station_number
	for(var/obj/item/smartphone/airplane/other as anything in subtypesof(/obj/item/smartphone/airplane))
		if(other::station_number != station_number)
			contacts += new /datum/phonecontact(other::station, other::station_number)

/obj/item/smartphone/airplane/attack_hand(mob/user, list/modifiers)
	. = ..()
	ui_interact(user)

/obj/item/smartphone/airplane/cockpit
	station = "Cockpit"
	station_number = "1800000001"
	icon_state = "phone_red"
	base_icon_state = "phone_red"

/obj/item/smartphone/airplane/forward_galley
	station = "Forward Galley"
	station_number = "1800000002"

/obj/item/smartphone/airplane/center_galley
	station = "Center Galley"
	station_number = "1800000003"

/obj/item/smartphone/airplane/lounge
	station = "Lounge Bar"
	station_number = "1800000004"

/obj/item/smartphone/airplane/cargo
	station = "Cargo Hold"
	station_number = "1800000005"

/obj/item/sim_card/airplane
	name = "\improper interphone SIM card"
	desc = "It only knows the numbers of one aircraft."
	phone_number = "1800000000"
