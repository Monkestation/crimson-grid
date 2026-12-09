/datum/quirk/darkpack/coldly_logical
	name = "Coldly Logical"
	desc = {"While some might refer to you as a “cold fish,” you have a knack for separating
			factual reporting from emotional or hysterical coloration. You may or may not be
			emotional yourself, but you can see clearly when others are clouding the facts
			with their feelings (+1 difficulty on all discs using emotion on you such as
			Presence and Melpominee)."}
	ttrpg_sources = list(/datum/source_book/vtm20 = 484)
	value = 1
	mob_trait = TRAIT_COLDLY_LOGICAL
	gain_text = span_notice("You know for a fact that facts and feeling are two distinct concepts")
	lose_text = span_notice("What is bias?")
	icon = FA_ICON_FACE_MEH
	failure_message = "What is bias?"
