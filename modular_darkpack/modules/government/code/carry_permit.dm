/obj/item/identification/carry_permit
	name = "concealed carry permit"
	desc = "A permit allowing it's holder to carry concealed firearms in public - authorized by the local police department."
	icon = 'modular_darkpack/modules/government/icons/docs.dmi'
	icon_state = "weapons"
	worn_icon_state = ""
	slot_flags = NONE
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/government/icons/docsonfloor.dmi')

	var/issuing_state = DEFAULT_STATE_NAME
	var/additional_text = ""

/obj/item/identification/carry_permit/get_owner_information(mob/user)
	var/id_examine = span_slightly_larger(separator_hr("You examine [src]..."))
	id_examine += "<div class='img_by_text_container'>"
	id_examine += "[icon2html(get_owner_id_photo(), user, extra_classes = "hugeicon")]"
	id_examine += "<div class='img_text'>"
	var/additional_blurb = additional_text ? " &bull; [additional_text]" : ""
	id_examine += span_notice(jointext(list(
		" &bull; Name: [owner]",
		" &bull; Birth Year: [dob]",
		" &bull; Issuing State: [issuing_state]",
		" &bull; Issued Year: [issued_year]",
		" &bull; Expiry Year: [expiry_year]",
		" &bull; Gender: [owner_gender]",
		additional_blurb,
	), "<br>"))
	id_examine += "</div>" // container
	id_examine += "</div>" // text

	return boxed_message(id_examine)
