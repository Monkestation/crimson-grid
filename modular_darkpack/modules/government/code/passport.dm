/obj/item/identification/passport
	name = "passport"
	desc = "A book with someone's license, photo, and identifying information. Don't lose it!"
	base_icon_state = "passport"
	icon_state = "passport1"

	/// Country of origin for the passport holder
	var/country_of_origin = "United States"

/obj/item/identification/passport/link_human(mob/living/carbon/human/user)
	. = ..()

	country_of_origin = user.dna.country_of_origin
	if(country_of_origin == "United States")
		country_of_origin = "[user.dna.state_of_origin], United States"
	icon_state = pick("[base_icon_state]1", base_icon_state)

/obj/item/identification/passport/examine(mob/user)
	. = ..()
	flick("[base_icon_state]0", src)

/obj/item/identification/passport/get_owner_information(mob/user)
	var/id_examine = span_slightly_larger(separator_hr("You examine [src]...</em>"))
	id_examine += "<div class='img_by_text_container'>"
	id_examine += "[icon2html(get_owner_id_photo(), user, extra_classes = "hugeicon")]"
	id_examine += "<div class='img_text'>"
	id_examine += span_notice(jointext(list(
		" &bull; Name: [owner]",
		" &bull; Birth Year: [dob]",
		" &bull; Issuing Country: [country_of_origin]",
		" &bull; Issued Year: [issued_year]",
		" &bull; Expiry Year: [expiry_year]",
		" &bull; Gender: [owner_gender]",
	), "<br>"))
	id_examine += "</div>" // container
	id_examine += "</div>" // text

	return boxed_message(id_examine)
