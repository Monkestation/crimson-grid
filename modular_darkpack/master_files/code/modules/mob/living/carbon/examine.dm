// extra fluff text for examines
/mob/proc/p_handsome_gorgeous(temp_gender)
	if(!temp_gender)
		temp_gender = gender
	var/list/male_descriptors = list("handsome", "attractive", "conventionally attractive")
	var/list/female_descriptors = list("stunning", "gorgeous", "hot.", "beautiful", "pretty")
	var/list/other_descriptors = list("attractive, but you struggle to make out their gender", "hot... or, handsome? Attractive", "absolutely stunning", "confoundingly gorgeous", "beautiful")
	if(temp_gender == MALE)
		return pick(male_descriptors)
	if(temp_gender == FEMALE)
		return pick(female_descriptors)
	return pick(pick(other_descriptors), pick(male_descriptors), pick(female_descriptors)) // drank all the gender fluid

/mob/living/carbon/proc/display_darkpack_examine_text(mob/user)
	. = list()
	// WEREWOLF
	var/datum/splat/werewolf/werewolf_splat = get_werewolf_splat(user)
	if(werewolf_splat && !(obscured_slots & HIDEFACE))
		. += werewolf_splat.examine_other_human(src)
	// WEREWOLF

/mob/living/carbon/human/display_darkpack_examine_text(mob/user)
	. = ..()

	var/smell_range = 1 // range to smell someone in examine
	if(HAS_TRAIT(user, TRAIT_KEEN_NOSE)) // if they have acute sense smell
		smell_range += 2
	var/mob/living/carbon/carbon_user = user
	if (istype(carbon_user) && carbon_user.dna.get_mutation(/datum/mutation/olfaction)) // auspex smell
		smell_range += 2

	var/list/zero = list(
		"Startlingly ugly. [p_are()] [p_they()] doing some awful cosplay...?",
		"JESUS, [p_they()] look[p_s()] like [p_they()] [p_are()] straight out of a horror movie!",
		"GOODNESS [p_they()] [p_are()] ugly.", "So ugly you could almost cry.",
	)
	var/list/one = list(
		"Yikes. [p_They()] [p_are()] not easy on the eyes.",
		"You wince slightly just looking at [p_them()].",
		"Someone clearly didn't win the genetic lottery.",
		"Definitely not winning any beauty contests.",
	)
	var/list/two = list(
		"Pretty average looking. Nothing to write home about.",
		"Neither here nor there in the looks department.",
		"Completely ordinary in appearance.",
		"The very definition of 'plain'.",
		"Not attractive, but not unattractive, either.",
	)
	var/list/three = list(
		"[p_They()] seem[p_s()] fairly attractive.",
		"A pleasant face, all things considered.",
		"Fairly attractive.", "[p_They()] [p_are()] [p_handsome_gorgeous()].",
	)
	var/list/four = list(
		"[p_They()] [p_are()] quite attractive.",
		"Easy on the eyes.", "Notably good looking.",
		"You find yourself staring at [p_them()].",
	)
	var/list/five = list(
		"[p_They()] [p_are()] very striking.",
		"[p_They()] [p_are()] [p_handsome_gorgeous()].",
		"Passersby struggle not to notice [p_them()].",
		"You find your eyes drawn to [p_them()].",
		"[p_They()] [p_are()] remarkably good looking.",
		"Heads turn as [p_they()] walk[p_s()] by.",
	)
	if(obscured_slots & HIDEFACE)
		return

	if(HAS_TRAIT(src, TRAIT_MASQUERADE_VIOLATING_FACE) || HAS_TRAIT(src, TRAIT_MASQUERADE_VIOLATING_EYES))
		switch(get_clan()?.alt_sprite)
			if("nosferatu")
				. += span_warning("[p_They()] look[p_s()] utterly deformed and inhuman!<br>")
			if("gargoyle")
				. += span_warning("[p_They()] seem[p_s()] to be made out of stone!<br>")
			if("kiasyd")
				if (!is_eyes_covered())
					. += span_boldwarning("[p_They()] [p_have()] no whites in [p_their()] eyes!</b><br>")
			if("rotten1")
				. += span_warning("[p_They()] seem[p_s()] oddly gaunt.<br>")
			if("rotten2")
				. += span_warning("[p_They()] [p_have()] a corpselike complexion.<br>")
			if("rotten3")
				. += span_boldwarning("[p_They()] [p_are()] a decayed corpse!<br>")
			if("rotten4")
				. += span_boldwarning("[p_They()] [p_are()] a skeletonised corpse!</b><br>")

	if(iszomboid(src) && !(obscured_slots & HIDEFACE)) // for necromancy player-controlled zombies
		. += span_danger("<b>[p_They()] [p_are()] a decayed corpse!</b><br>")

	if(HAS_TRAIT(src, TRAIT_SERPENTIS_SKIN) && !(HIDEJUMPSUIT)) // 'hidden by modest clothing'
		. += span_danger("[p_They()] [p_are()] covered in... scales!?<br>")

	if(get_dist(user, src) <= smell_range)
		if(HAS_TRAIT(src, TRAIT_ANIMAL_MUSK))
			. += span_warning("[p_They()] smell[p_s()] weirdly animal like...<br>")
		if(HAS_TRAIT(src, TRAIT_GRAVE_SMELL))
			. += span_warning("[p_They()] smell[p_s()] like petrichor and freshly turned soil.<br>")

	if(HAS_TRAIT(src, TRAIT_BEACON_OF_THE_UNHOLY))
		if(isliving(user))
			var/mob/living/living_user = user
			if(living_user.mind.holy_role)
				. += span_cult("[p_They()] radiate[p_s()] palpable evil! Something is terribly wrong with [p_them()]!")

	if(HAS_TRAIT(src, TRAIT_OUTSIDER))
		if(isliving(user))
			var/mob/living/living_user = user
			if(get_werewolf_splat(living_user) && !HAS_TRAIT(user, TRAIT_OUTSIDER))
				. += span_warning("We've heard rumors of [p_them()], an outsider to our ways!")

	if((!is_eyes_covered()) && HAS_TRAIT(src, TRAIT_GLOWING_EYES))
		. += span_warning("[p_Their()] eyes glow unnaturally!<br>")

	if((!is_eyes_covered()) && HAS_TRAIT(src, TRAIT_REFLECTIVE_EYES))
		. += span_warning("[p_Their()] eyes shine unnaturally!<br>")

	if((!is_eyes_covered()) && HAS_TRAIT(src, TRAIT_ABYSSAL_EYES))
		. += span_warning("[p_Their()] eyes are filled with an inky darkness!<br>")

	if(!(obscured_slots & HIDEFACE))
		var/visible_appearance = st_get_stat(STAT_APPEARANCE)
		if(istype(carbon_user))
			if((dna?.species?.species_type != carbon_user.dna?.species?.species_type) && !get_werewolf_splat(user))
				visible_appearance = min(visible_appearance, 1)
		switch(visible_appearance)
			if(0)
				. += span_bolddanger("[pick(zero)]<br>")
			if(1)
				. += span_danger("[pick(one)]<br>")
			if(2)
				. += span_notice("[pick(two)]<br>")
			if(3)
				. += span_nicegreen("[pick(three)]<br>")
			if(4)
				. += span_purple("[pick(four)]<br>")
			if(5 to INFINITY)
				. += span_rose(span_bold("[pick(five)]<br>"))
		if(HAS_TRAIT(src, TRAIT_PERMAFANGS) && !HAS_TRAIT(src, TRAIT_DULLFANGS))
			. += span_warning("[p_They()] [p_have()] visible fangs in [p_their()] mouth.<br>")
		if(HAS_TRAIT(src, TRAIT_DISFIGURED_APPEARANCE))
			. += span_warning("[p_They()] [p_are()] visibly disfigured.<br>")
	if(!src.head)
		if(HAS_TRAIT(src, TRAIT_THIRD_EYE))
			. += span_bolddanger("[p_They()] [p_have()] a third eye on [p_their()] forehead!<br>")
		if(HAS_TRAIT(src, TRAIT_BETRAYERS_MARK))
			if(isliving(user))
				var/mob/living/living_user = user
				if(living_user.is_clan(/datum/subsplat/vampire_clan/tremere))
					. += span_bolddanger("[p_They()] [p_have()] a glowing 'T' on [p_their()] forehead - the Mark of a traitor to Clan Tremere!<br>")
