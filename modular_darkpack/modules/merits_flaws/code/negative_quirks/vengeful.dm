/datum/quirk/darkpack/vengeful
	name = "Vengeful"
	desc = {"You have a score to settle, incurred either during your mortal days or
			when you were Embraced. You are obsessed with taking vengeance against
			a particular individual or group, and it is the overriding priority in
			every situation. This is a roleplay trait and does not incur any gameplay
			mechanics - by taking it, you will be expected to roleplay a character
			obsessed with vengeance."}
	ttrpg_sources = list(/datum/source_book/vtm20 = 486)
	value = -1 // its a 2pt flaw in tabletop but lets be honest bro
	gain_text = span_notice("You become obsessed with vengeance.")
	lose_text = span_notice("You don't really care about vengeance anymore.")
	icon = FA_ICON_FACE_ANGRY
	failure_message = "You don't really care about vengeance anymore."
	roleplay_only = TRUE
