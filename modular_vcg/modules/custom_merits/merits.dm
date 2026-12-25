/datum/quirk/darkpack/homestuck
	name = "Home Stuck"
	desc = "Your speech is hard to understand for others."
	value = 0
	icon = FA_ICON_HOUSE_USER
	allowed_splats = list(SPLAT_KINDRED, SPLAT_GHOUL)
	included_clans = list(VAMPIRE_CLAN_MALKAVIAN)

/datum/quirk/darkpack/homestuck/add(client/client_source)
	quirk_holder.AddComponent(/datum/component/speechmod, replacements = list("a"="4", "A"="4", "i"="1", "I"="1", "e"="3", "E"="3"), uppercase = TRUE)

/datum/quirk/darkpack/persistent_scars
	name = "Persistent Scars"
	desc = "You have scars that seem to persist for a longer time. "
	value = 0
	icon = FA_ICON_HAND_DOTS
	allowed_splats = list(SPLAT_KINDRED)

/datum/quirk/item_quirk/photographer
	darkpack_allowed = TRUE

/datum/quirk/darkpack/ghoul_armblade
	name = "Armblade"
	desc = "Through vicissitude, one of your arms has been given a horrifyingly sharp bone blade that is concealed."
	value = 5
	icon = FA_ICON_PERSON_RIFLE
	allowed_splats = list(SPLAT_GHOUL)
	included_clans = list(VAMPIRE_CLAN_TZIMISCE)

/datum/quirk/darkpack/ghoul_armblade/add_unique(client/client_source)
	var/mob/living/carbon/human/human_holder = quirk_holder
	var/obj/item/organ/cyberimp/arm/toolkit/tzimisce/arm_blade = new()
	arm_blade.Insert(human_holder)
