/datum/socialrole/bouncer/endron
	min_age = 18
	max_age = 55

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

	shoes = list(/obj/item/clothing/shoes/vampire/jackboots)
	uniforms = list(/obj/item/clothing/under/vampire/pentex_turtleneck)
	gloves = list(/obj/item/clothing/gloves/vampire/work)
	suits = list(/obj/item/clothing/suit/vampire/vest)
	glasses = list(/obj/item/clothing/glasses/vampire/sun)
	hats = list(/obj/item/clothing/head/beret/black)
	masks = list(/obj/item/clothing/mask/vampire/balaclava)
	pockets = list(
		/obj/item/vamp/keys/npc,
		/obj/item/smartphone
	)

	primary_weapons = list(
		/obj/item/gun/ballistic/automatic/darkpack/mp5 = 90,
		/obj/item/gun/ballistic/automatic/pistol/darkpack/deagle = 10,
	)
	secondary_weapons = list(
		/obj/item/melee/baton/vamp = 100,
	)

	neutral_phrases = list(
		"No loitering.",
		"I get paid to keep people like you out of here.",
		"I could go for some wolf-meat right about now.",
		"Like the uniform?",
		"Hey, catch me later, I'll buy you a beer."
	)
	random_phrases = list(
		"It's been a real quiet night.",
		"My brothers and father work for Endron, too."
	)
	answer_phrases = list("I need some coffee.")
	help_phrases = list(
		"It's go time!",
		"Stop right there!!",
		"Drop your weapon!",
		"Freeze!!",
		"Not just a mall cop, you know!"
	)

/datum/socialrole/bouncer/endron/lab
	uniforms = list(/obj/item/clothing/under/vampire/pentex_janitor)
	gloves = list(/obj/item/clothing/gloves/vampire/latex)
	glasses = list(/obj/item/clothing/glasses/vampire/sun)
	hats = list(/obj/item/clothing/head/beret/black)
	masks = list(/obj/item/clothing/mask/gas/explorer)

/datum/socialrole/bouncer/endron/exec
	uniforms = list(/obj/item/clothing/under/vampire/pentex_suit)
	hats = list(/obj/item/clothing/head/vampire/pentex_beret)
	masks = list(/obj/item/clothing/mask/gas/sechailer)
