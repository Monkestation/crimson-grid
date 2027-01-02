/datum/socialrole/poor
	min_age = 45
	max_age = 85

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
		"Sideburns"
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

	pockets = list(
		/obj/item/vamp/keys/hack,
		/obj/item/smartphone
	)


	male_phrases = list(
		"Fuck, shit, daa-amn...",
		"We're fucked!",
		"Grubrhggsmm...",
		"Brrr.",
		"Drunk..."
	)
	female_phrases = list(
		"Fuck, shit, daa-amn...",
		"We're fucked!",
		"Grubrhggsmm...",
		"Brrr.",
		"Drunk..."
	)
	neutral_phrases = list(
		"Fuck, shit, daa-amn...",
		"We're fucked!",
		"Grubrhggsmm...",
		"Brrr.",
		"Drunk..."
	)
	random_phrases = list(
		"Fuck, shit, daa-amn...",
		"We're fucked!",
		"Grubrhggsmm...",
		"Brrr.",
		"Drunk..."
	)
	answer_phrases = list(
		"Fuck, shit, daa-amn...",
		"We're fucked!",
		"Grubrhggsmm...",
		"Brrr.",
		"Drunk..."
	)
	help_phrases = list(
		"Aaaugh!",
		"AAAAHHHH!!",
		"What the fuck? WHO'RE YOU?!",
		"Shit!",
		"Ass!",
		"Dick!"
	)
	// CRIMSON EDIT ADDITION START - drug dealing
	drug_refusal_phrases = list(
		"I'll get you the money tommorow I promise..",
		"Can't you go cheaper?",
		"Too expensive.."
	)
	// CRIMSON EDIT ADDITION END - drug dealing

/datum/socialrole/poor/female
	preferred_gender = FEMALE

	shoes = list(/obj/item/clothing/shoes/vampire/brown)
	uniforms = list(/obj/item/clothing/under/vampire/homeless/female)
	suits = list(/obj/item/clothing/suit/vampire/coat/alt)
	hats = list(/obj/item/clothing/head/vampire/beanie/homeless)

/datum/socialrole/poor/male
	preferred_gender = MALE

	shoes = list(/obj/item/clothing/shoes/vampire/jackboots/work)
	uniforms = list(/obj/item/clothing/under/vampire/homeless)
	suits = list(/obj/item/clothing/suit/vampire/coat)
	hats = list(/obj/item/clothing/head/vampire/beanie/black)
	gloves = list(/obj/item/clothing/gloves/vampire/work)
	neck = list(
		/obj/item/clothing/neck/vampire/scarf/red,
		/obj/item/clothing/neck/vampire/scarf,
		/obj/item/clothing/neck/vampire/scarf/blue,
		/obj/item/clothing/neck/vampire/scarf/green,
		/obj/item/clothing/neck/vampire/scarf/white
	)

