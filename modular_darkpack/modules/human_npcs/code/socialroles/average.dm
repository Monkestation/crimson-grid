/datum/socialrole/average/female
	min_age = 18
	max_age = 85
	preferred_gender = FEMALE

	hair_colors = list(
		"#040404",	//Black
		"#120b05",	//Dark Brown
		"#342414",	//Brown
		"#554433",	//Light Brown
		"#695c3b",	//Dark Blond
		"#ad924e",	//Blond
		"#dac07f",	//Light Blond
		"#802400",	//Ginger
		"#a5380e",	//Ginger alt
		"#ffeace",	//Albino
		"#650b0b",	//Punk Red
		"#14350e",	//Punk Green
		"#080918"	//Punk Blue
	)
	female_hair = list(
		"Ahoge",
		"Long Bedhead",
		"Beehive",
		"Beehive 2",
		"Bob Hair",
		"Bob Hair 2",
		"Bob Hair 3",
		"Bob Hair 4",
		"Bobcurl",
		"Braided",
		"Braided Front",
		"Braid (Short)",
		"Braid (Low)",
		"Bun Head",
		"Bun Head 2",
		"Bun Head 3",
		"Bun (Large)",
		"Bun (Tight)",
		"Double Bun",
		"Emo",
		"Emo Fringe",
		"Feather",
		"Gentle",
		"Long Hair 1",
		"Long Hair 2",
		"Long Hair 3",
		"Long Over Eye",
		"Long Emo",
		"Long Fringe",
		"Ponytail",
		"Ponytail 2",
		"Ponytail 3",
		"Ponytail 4",
		"Ponytail 5",
		"Ponytail 6",
		"Ponytail 7",
		"Ponytail (High)",
		"Ponytail (Short)",
		"Ponytail (Long)",
		"Ponytail (Country)",
		"Ponytail (Fringe)",
		"Poofy",
		"Short Hair Rosa",
		"Shoulder-length Hair",
		"Volaju"
	)

	shoes = list(
		/obj/item/clothing/shoes/vampire/heels,
		/obj/item/clothing/shoes/vampire/sneakers,
		/obj/item/clothing/shoes/vampire/jackboots
	)
	uniforms = list(
		/obj/item/clothing/under/vampire/black,
		/obj/item/clothing/under/vampire/red,
		/obj/item/clothing/under/vampire/gothic
	)
	pockets = list(
		/obj/item/vamp/keys/npc,
		/obj/item/smartphone
	)

	female_phrases = list(
		"What do you need?",
		"Do you need something?",
		"Do I really need to answer?",
		"I'm late.",
		"Pervert...",
		"Can't speak right now.",
		"Buy yourself a watch",
		"Hey.",
		"Go away."
	)
	neutral_phrases = list(
		"What do you need?",
		"Do you need something?",
		"Do I really need to answer?",
		"I'm late.",
		"Pervert...",
		"Can't speak right now.",
		"Buy yourself a watch",
		"It's %CURRENT_YEAR%, get over it.",
		"Hey.",
		"Go away."
	)
	random_phrases = list(
		"Hey, fatso!",
		"I miss my beer...",
		"What's up?",
		"Heyyyyy.",
		"Do I know you?",
		"There's something wrong with this city, you know?",
		"Oh, wow."
	)
	answer_phrases = list(
		"I'm trying...",
		"Crazy.",
		"Things aren't good, baby.",
		"You mixed me up with someone else.",
		"Yeah, exactly.",
		"Okay...",
		"Fine."
	)
	help_phrases = list(
		"Oh God!",
		"Go away!!",
		"What the heck is happening?!",
		"Stop!",
		"Someone, help!",
		"Mommy!"
	)

/datum/socialrole/average/female/clubbing
	job_subplan = /datum/bt_node/subtree/npc_job_clubbing

	min_age = 21
	max_age = 35

	undershirt = "Nude" // Looks bad with the scene clothing otherwise

	uniforms = list(
		/obj/item/clothing/under/vampire/black,
		/obj/item/clothing/under/vampire/red,
		/obj/item/clothing/under/vampire/gothic,
		/obj/item/clothing/under/vampire/sceneleopard,
		/obj/item/clothing/under/vampire/scenemoody,
		/obj/item/clothing/under/vampire/scenezim,
		/obj/item/clothing/under/vampire/scenepink,
	)
	shoes = list(
		/obj/item/clothing/shoes/vampire/heels,
		/obj/item/clothing/shoes/vampire/sneakers,
		/obj/item/clothing/shoes/vampire/jackboots,
		/obj/item/clothing/shoes/vampire/blackfur,
		/obj/item/clothing/shoes/vampire/brownfur,
		/obj/item/clothing/shoes/vampire/pumped,
	)
	christmas_outerwear = FALSE

/datum/socialrole/average/male
	min_age = 18
	max_age = 85
	preferred_gender = MALE

	hair_colors = list(
		"#040404",	//Black
		"#120b05",	//Dark Brown
		"#342414",	//Brown
		"#554433",	//Light Brown
		"#695c3b",	//Dark Blond
		"#ad924e",	//Blond
		"#dac07f",	//Light Blond
		"#802400",	//Ginger
		"#a5380e",	//Ginger alt
		"#ffeace",	//Albino
		"#650b0b",	//Punk Red
		"#14350e",	//Punk Green
		"#080918"	//Punk Blue
	)
	male_hair = list(
		"Balding Hair",
		"Bedhead",
		"Bedhead 2",
		"Bedhead 3",
		"Boddicker",
		"Business Hair",
		"Business Hair 2",
		"Business Hair 3",
		"Business Hair 4",
		"Coffee House",
		"Combover",
		"Crewcut",
		"Father",
		"Flat Top",
		"Gelled Back",
		"Joestar",
		"Keanu Hair",
		"Oxton",
		"Volaju"
	)
	male_facial = list(
		"Beard (Abraham Lincoln)",
		"Beard (Chinstrap)",
		"Beard (Full)",
		"Beard (Cropped Fullbeard)",
		"Beard (Hipster)",
		"Beard (Neckbeard)",
		"Beard (Three o Clock Shadow)",
		"Beard (Five o Clock Shadow)",
		"Beard (Seven o Clock Shadow)",
		"Moustache (Hulk Hogan)",
		"Moustache (Watson)",
		"Sideburns (Elvis)",
		"Sideburns",
		"Shaved"
	)

	shoes = list(
		/obj/item/clothing/shoes/vampire/sneakers,
		/obj/item/clothing/shoes/vampire,
		/obj/item/clothing/shoes/vampire/brown
	)
	uniforms = list(
		/obj/item/clothing/under/vampire/mechanic,
		/obj/item/clothing/under/vampire/sport,
		/obj/item/clothing/under/vampire/office,
		/obj/item/clothing/under/vampire/sexy,
		/obj/item/clothing/under/vampire/slickback,
		/obj/item/clothing/under/vampire/emo
	)
	pockets = list(
		/obj/item/vamp/keys/npc,
		/obj/item/smartphone
	)

	male_phrases = list(
		"Need something? Or are you just trying to waste my time?",
		"What's up?",
		"What'd you say?",
		"I'm late, my wife is gonna kill me.",
		"You heard about the new place in town..?",
		"Can't speak right now.",
		"Good night I guess?",
		"Guh...",
		"I dunno what to say.",
		"That's all, folks."
	)
	neutral_phrases = list(
		"What do you need, mate?",
		"Do you need something?",
		"Can you repeat what you were saying?",
		"I'm late, don't interrupt me.",
		"Check the bar if you want somebody to bother...",
		"Can't speak right now.",
		"It's %CURRENT_YEAR%, get over it.",
		"Goodnight, I guess?",
		"Guh...",
		"I dunno what to say.",
		"That's all, folks."
	)
	random_phrases = list(
		"Hey, mate!",
		"I miss my beer...",
		"Everything okay?",
		"Hello.",
		"Haven't I seen you around before?",
		"Something wrong here.",
		"Oooh, dude..."
	)
	answer_phrases = list(
		"Trying...",
		"Awesome.",
		"Bad, mate.",
		"You picked wrong person.",
		"Yeah, right.",
		"O'kaay...",
		"Nice."
	)
	help_phrases = list(
		"Oh God!",
		"Go away!!",
		"What the hell is happening?!",
		"Stop!",
		"Someone, help!",
		"Mommy!"
	)

/datum/socialrole/average/male/clubbing
	job_subplan = /datum/bt_node/subtree/npc_job_clubbing

	min_age = 21
	max_age = 35

	uniforms = list(
		/obj/item/clothing/under/vampire/sport,
		/obj/item/clothing/under/vampire/office,
		/obj/item/clothing/under/vampire/sexy,
		/obj/item/clothing/under/vampire/slickback,
		/obj/item/clothing/under/vampire/emo
	)
	christmas_outerwear = FALSE
