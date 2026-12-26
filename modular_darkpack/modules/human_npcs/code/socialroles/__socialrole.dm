/mob/living/carbon/human/npc/proc/get_socialrole_type()
	return socialrole_type

/datum/socialrole
	var/datum/bt_node/job_subplan
	var/datum/bt_node/job_parallel_search_subplan

	//For randomizing
	var/list/s_tones
	var/min_age = 18
	var/max_age = 85
	var/preferred_gender
	var/list/male_names
	var/list/female_names
	var/list/surnames

	//Hair shit
	var/list/hair_colors = list(
		"#040404", //Black
		"#120b05", //Dark Brown
		"#342414", //Brown
		"#554433", //Light Brown
		"#695c3b", //Dark Blond
		"#ad924e", //Blond
		"#dac07f", //Light Blond
		"#802400", //Ginger
		"#a5380e", //Ginger alt
		"#ffeace", //Albino
		"#650b0b", //Punk Red
		"#14350e", //Punk Green
		"#080918", //Punk Blue
	)
	var/list/male_hair
	var/list/male_facial
	var/list/female_hair

	var/underwear
	var/undershirt
	var/socks

	// TODO: refactor this into a premade outfit
	var/list/backpacks = list(
		/obj/item/storage/backpack/satchel,
		/obj/item/storage/backpack/satchel/leather
	)
	var/list/shoes
	var/list/uniforms
	var/list/belts
	var/list/suits
	var/list/hats
	var/list/gloves
	var/list/masks
	var/list/neck
	var/list/ears
	var/list/glasses
	var/list/inhand_items
	var/list/pockets
	/// If we spawn with some extra funny christmas clothing in the festive season.
	var/christmas_outerwear = TRUE

	//For workers and police
	var/obj/item/card/id/id_type

	//What will npc use in fight, if so
	var/list/primary_weapons
	var/list/secondary_weapons

	//For reaction
	var/list/male_phrases = list(
		"My wife is waiting for me at home...",
		"Sorry, pal, not today.",
		"Go find yourself someone at the bar, I'm busy.",
	)
	var/list/female_phrases = list(
		"Buy yourself a watch.",
		"I'm going to scream if you keep it up!",
		"Don't touch me.",
	)
	var/list/neutral_phrases = list(
		"Fuck off.",
		"Go on your way.",
		"Not the best time to talk right now, pal.",
		"Mgmmph...",
		"Do I know you?",
		"I don't have much time.",
		"It's %CURRENT_YEAR% get over it."
	)
	var/list/random_phrases = list(
		"You a foreigner?...",
		"It seems I've been going around here in circles for the third time, already.",
		"Watch where you're walkin'!",
		"Go back to the drains where you came from.",
		"Tourists... Pheh.",
		"Rumors travel fast.",
	)
	var/list/answer_phrases = list(
		"I agree.",
		"Yes-yes...",
		"Exactly.",
		"Maybe.",
		"Exactly.",
		"Affirmative..",
	)
	var/list/help_phrases = list(
		"Help!",
		"Help Me!!",
		"What the hell's going on here!?",
		"Shoot!!",
	)
	var/list/car_dodged_phrases = list(
		"WOAH!",
		"Watch where you're going!",
		"Holy shit!",
		"Watch it!",
		"Learn to drive!",
		"You almost ran me over!",
		"What the fuck!?",
	)
	var/static/list/open_carrying_phrases = list(
		"Is that...?!",
		"Are you carrying a weapon?!",
		"Oh my god, are you carrying a weapon?",
		"Someone needs to call the police, that's crazy.",
		"Just rob a bank or something?",
		"That's illegal, you know.",
		"Open carrying a weapon in %CURRENT_YEAR% is crazy.",
		"That's a crime, you know.",
		"You should put that weapon away.",
		"Are you crazy? You can't just carry a weapon around like that.",
		"This is California, psycho. Put the weapon away.",
		"In what world is it okay to open carry a weapon like that? Put it away.",
		"It's %CURRENT_YEAR%, not 1816.",
		"The cops are going to shoot you, dude.",
		"Crazy. You should put that away before you get shot.",
		"Holy crap, someone call the cops! That psycho has a weapon!"
	)

	//Phrase said when someone is denied entry to a building
	var/denial_phrases = list(
		"You aren't on the list.",
		"No entry. Not for you.",
		"It's a private gathering, past here."
	)
	var/entry_phrases = list(
		"Good to see you again.",
		"Welcome to the dark side.",
		"We've been expecting you.",
		"A pleasure, as always."
	)
	var/police_block_phrases = list(
		"Oh yeah? Why don't you come back with a warrant?",
		"You aren't getting in without a warrant.",
		"I know my rights. You stay the hell out."
	)
	var/block_phrases = list(
		"I thought we told you to piss off.",
		"For the last time, you aren't getting in.",
		"Nice story, bucko. Now scram."
	)
	// CRIMSON EDIT ADDITION START - drug dealing
	var/list/drug_purchase_phrases = list(
		"Here you go.",
	)
	var/list/drug_refusal_phrases = list(
		"That looks like crap.",
		"Get lost."
	)
	var/list/drug_witness_phrases = list(
		"I'm calling the cops!"
	)
	var/list/drug_turf_phrases = list(
		"You're selling on the wrong turf!"
	)
	// CRIMSON EDIT ADDITION END - drug dealing

	// var/is_criminal = FALSE

/datum/socialrole/proc/get_annoyed_phrase(mob/living/speaker)
	if(prob(50))
		if(speaker.gender == MALE && length(male_phrases))
			return get_phrase("male_phrases")
		else if(speaker.gender == FEMALE && length(female_phrases))
			return get_phrase("female_phrases")
	return get_phrase("neutral_phrases")

/datum/socialrole/proc/get_phrase(phrase_type)
	if(!phrase_type)
		return
	if(!vars.Find(phrase_type))
		CRASH("\"[phrase_type]\" is not a real varible on socialroles.")

	var/list/role_phrases = vars[phrase_type]

	if(!length(role_phrases))
		return

	var/phrase = pick(role_phrases)
	if(phrase)
		phrase = regex_phrase(phrase)

	return phrase

/datum/socialrole/proc/regex_phrase(phrase)
	phrase = replacetext(phrase, "%CURRENT_YEAR%", CURRENT_STATION_YEAR)

	return phrase

//CG Edit Start: Introduces a weight to NPC age rolls to cut down on the ammount of old people out on town in the middle of the night
/mob/living/carbon/human/npc/proc/rollnormalizedage()
	if(socialrole.max_age < 50) // No need to normalize if the roll already does not include old people
		return rand(socialrole.min_age, socialrole.max_age)
	if(prob(20))
		return rand(50, socialrole.max_age)
	return rand(socialrole.min_age, 49)
//CG Edit End

/mob/living/carbon/human/npc/proc/assign_socialrole(datum/socialrole/social_role_type, dont_random)
	socialrole = GLOB.npc_social_roles[social_role_type]

	fully_replace_character_name(name, real_name)
	// is_criminal = socialrole.is_criminal

	if(!dont_random)
		if(socialrole.preferred_gender)
			gender = socialrole.preferred_gender
			if(gender_has_physique(socialrole.preferred_gender))
				physique = gender
		var/list/m_names = list()
		var/list/f_names = list()
		var/list/s_names = list()
		var/random_name
		if(socialrole.male_names)
			m_names = socialrole.male_names
		else
			m_names = GLOB.first_names_male
		if(socialrole.female_names)
			f_names = socialrole.female_names
		else
			f_names = GLOB.first_names_female
		if(socialrole.surnames)
			s_names = socialrole.surnames
		else
			s_names = GLOB.last_names
		//CG Edit Start: Introduces a weight to NPC age rolls to cut down on the ammount of old people out on town in the middle of the night
		age = rollnormalizedage()
		//CG Edit End
		if(length(socialrole.s_tones))
			skin_tone = pick(socialrole.s_tones)

		if(age >= 55)
			set_haircolor("#a2a2a2", update = FALSE)
			set_facial_haircolor(hair_color, update = FALSE)
		else
			set_haircolor(pick(socialrole.hair_colors), update = FALSE)
			set_facial_haircolor(hair_color, update = FALSE)
		if(gender == MALE)
			set_hairstyle(pick(socialrole.male_hair), update = FALSE)
			if(prob(25) || age >= 25)
				set_facial_hairstyle(pick(socialrole.male_facial), update = FALSE)
			else
				set_facial_hairstyle("Shaved", update = FALSE)
			random_name = "[pick(m_names)] [pick(s_names)]"
			fully_replace_character_name(newname = random_name)
		else if(gender == FEMALE)
			set_hairstyle(pick(socialrole.female_hair), update = FALSE)
			set_facial_hairstyle("Shaved", update = FALSE)
			random_name = "[pick(f_names)] [pick(s_names)]"
			fully_replace_character_name(newname = random_name)

		update_visible_name()
		if(socialrole.underwear)
			underwear = socialrole.underwear
		else
			underwear = random_underwear(gender)

		if(prob(50))
			underwear_color = eye_color_left

		if(socialrole.undershirt)
			undershirt = socialrole.undershirt
		else
			if(prob(50) || gender == FEMALE)
				undershirt = random_undershirt(gender)

		if(socialrole.socks)
			socks = socialrole.socks
		else
			if(prob(25))
				socks = random_socks()

		update_body()
		update_hair()

	var/datum/outfit/O = new()
	if(length(socialrole.backpacks))
		O.back = pick(socialrole.backpacks)
	if(length(socialrole.uniforms))
		O.uniform = pick(socialrole.uniforms)
	if(length(socialrole.belts))
		O.belt = pick(socialrole.belts)
	if(length(socialrole.suits))
		O.suit = pick(socialrole.suits)
	if(length(socialrole.gloves))
		O.gloves = pick(socialrole.gloves)
	if(length(socialrole.shoes))
		O.shoes = pick(socialrole.shoes)
	if(length(socialrole.hats))
		O.head = pick(socialrole.hats)
	if(length(socialrole.masks))
		O.mask = pick(socialrole.masks)
	if(length(socialrole.neck))
		O.neck = pick(socialrole.neck)
	if(length(socialrole.ears))
		O.ears = pick(socialrole.ears)
	if(length(socialrole.glasses))
		O.glasses = pick(socialrole.glasses)
	if(length(socialrole.inhand_items))
		O.r_hand = pick(socialrole.inhand_items)

	if(check_holidays(FESTIVE_SEASON) && socialrole.christmas_outerwear)
		if(!length(O.suit))
			O.suit = pick(list(
				/obj/item/clothing/suit/vampire/coat/winter,
				/obj/item/clothing/suit/vampire/coat/winter/alt
			))
		if(!length(O.neck) && prob(50))
			O.neck = pick(list(
				/obj/item/clothing/neck/vampire/scarf/red,
				/obj/item/clothing/neck/vampire/scarf,
				/obj/item/clothing/neck/vampire/scarf/blue,
				/obj/item/clothing/neck/vampire/scarf/green,
				/obj/item/clothing/neck/vampire/scarf/white
			))

	if(socialrole.id_type)
		O.id = socialrole.id_type
	if(O.uniform && length(socialrole.pockets))
		O.l_pocket = pick(socialrole.pockets)
		if(length(socialrole.pockets) > 1 && prob(25))
			var/list/another_pocket = socialrole.pockets.Copy()
			another_pocket -= O.l_pocket
			O.r_pocket = pick(another_pocket)
	var/outfit_hand = O.r_hand ? get_empty_held_index_for_side(RIGHT_HANDS) : null
	equipOutfit(O)
	if(outfit_hand)
		var/obj/item/outfit_item = get_item_for_held_index(outfit_hand)
		if(istype(outfit_item, O.r_hand))
			ai_controller?.insert_blackboard_key_lazylist(BB_ITEMS_OWNED, outfit_item)
	qdel(O)

	bind_weapon(pick_weight(socialrole.primary_weapons))
	bind_weapon(pick_weight(socialrole.secondary_weapons))

	dna.update_dna_identity()

	if(socialrole.job_subplan)
		ai_controller?.set_behavior_tree_override(SUBPLAN_ID_JOB, socialrole.job_subplan)
	if(socialrole.job_parallel_search_subplan)
		ai_controller?.set_behavior_tree_override(SUBPLAN_ID_JOB_PARALLEL_SEARCH, socialrole.job_parallel_search_subplan)

/mob/living/carbon/human/npc/proc/bind_weapon(obj/item/weapon_type,	extra_loaded_rounds = 6, extra_mags = 2)
	if(!ispath(weapon_type))
		return
	var/obj/item/my_weapon = new weapon_type(src)

	if(!src.put_in_hands(my_weapon))
		my_weapon.equip_to_best_slot(src)

	ai_controller.add_blackboard_key_lazylist(BB_ITEMS_OWNED, my_weapon)

	var/obj/item/gun/ballistic/firearm = astype(my_weapon)
	if(!firearm)
		return
	var/ammo_type = firearm.internal_magazine ? firearm.magazine?.ammo_type : firearm.spawn_magazine_type
	if(!ispath(ammo_type))
		return
	var/spares = firearm.internal_magazine ? extra_loaded_rounds : extra_mags
	for(var/index in 1 to spares)
		var/obj/item/spare = new ammo_type(src)
		if(!equip_to_appropriate_slot(spare))
			equip_to_storage(spare, ITEM_SLOT_BACK, indirect_action = TRUE, del_on_fail = TRUE)
