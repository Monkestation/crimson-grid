// BASE AREAS

/area/vtm/santamonica
	name = "Exterior"
	outdoors = TRUE
	icon_state = "sewer"
	icon = 'modular_darkpack/modules/areas/icons/areas.dmi'
	zone_type = ZONE_MASQUERADE

/area/vtm/santamonica/interior
	name = "Interior"
	icon_state = "interior"
	ambience_index = AMBIENCE_OFFICE
	outdoors = FALSE
	sound_environment = SOUND_ENVIRONMENT_ROOM
	ambient_buzz = 'modular_darkpack/modules/ambience/sounds/interior_generic.ogg'
	ambient_buzz_vol = 30

// DISTRICTS

/area/vtm/santamonica/marina
	name = "Marina District"
	icon_state = "marina"
	icon = 'modular_darkpack/modules/santamonica/icons/areas.dmi'
	music_index = MUSIC_SANTAMONICA
	ambience_index = AMBIENCE_BEACH
	ambient_buzz = 'modular_darkpack/modules/ambience/sounds/city_01.ogg'

/area/vtm/santamonica/marina/west
	name = "Marina District - West End"
	ambience_index = AMBIENCE_CITY

/area/vtm/santamonica/marina/beach
	name = "Marina District - Beachside"

/area/vtm/santamonica/marina/fishers
	name = "Marina District - Fisherman's Wharf"

/area/vtm/santamonica/marina/pier
	name = "Marina District - Pier"

/area/vtm/santamonica/marina/pier/below
	name = "Marina District - Below Pier"
	outdoors = FALSE

/area/vtm/santamonica/heritage
	name = "Heritage District"
	icon_state = "heritage"
	icon = 'modular_darkpack/modules/santamonica/icons/areas.dmi'
	ambient_buzz = 'modular_darkpack/modules/ambience/sounds/city_01.ogg'

/area/vtm/santamonica/heritage/italy
	name = "Heritage District - Little Italy"

/area/vtm/santamonica/heritage/china
	name = "Heritage District - Chinatown"
	musictracks = list('modular_darkpack/modules/ambience/sounds/music/chinatown.ogg')

/area/vtm/santamonica/commerce
	name = "Commerce District"
	icon_state = "commerce"
	icon = 'modular_darkpack/modules/santamonica/icons/areas.dmi'
	ambient_buzz = 'modular_darkpack/modules/ambience/sounds/city_01.ogg'

// SHOPS

/area/vtm/interior/shop/diner
	name = "Sunset Diner"

/area/vtm/interior/shop/icecream
	name = "Icecream Parlor"

/area/vtm/interior/shop/tattoo
	name = "Tattoo Studio"

/area/vtm/interior/shop/antique
	name = "Antique Store"

/area/vtm/interior/shop/fancyclothes
	name = "Upscale Boutique"

/area/vtm/interior/shop/pizza
	name = "Papa's Pizzaria"

/area/vtm/interior/shop/deli
	name = "Italian Deli"

/area/vtm/interior/shop/carnivalgames
	name = "Carnival Game Shack"

/area/vtm/interior/shop/carnivalgames/construction
	name = "Carnival Game Shack - In Construction"

/area/vtm/interior/shop/gasstation/endron
	name = "Endroil Gas Station"
	music_index = MUSIC_ENDRON

// MOTELS

/area/vtm/santamonica/motel
	name = "Coastside Motel - Courtyard"
	outdoors = TRUE
	icon_state = "hotel"

/area/vtm/santamonica/motel/interior
	name = "Coastside Motel"
	ambience_index = AMBIENCE_OFFICE
	outdoors = FALSE

/area/vtm/santamonica/anarchmotel
	name = "Old Marina Motel - Courtyard"
	outdoors = TRUE
	icon_state = "hotel"

/area/vtm/santamonica/anarchmotel/interior
	name = "Old Marina Motel"
	ambience_index = AMBIENCE_OFFICE
	music_index = MUSIC_BAR
	outdoors = FALSE

// RESIDENCES

/area/vtm/interior/apartment/fifthave
	name = "5th Avenue Apartments"

/area/vtm/interior/apartment/penthouse
	name = "Millenium Apartments - Landlord's Club Penthouse"

/area/vtm/interior/apartment/italy
	name = "Heritage District - Little Italy Apartments"

/area/vtm/interior/apartment/china
	name = "Heritage District - Chinatown Apartments"

// MISC

/area/vtm/santamonica/interior/carwash
	name = "Car Wash"

/area/vtm/santamonica/interior/citymaint
	name = "City Maintenance Office"

/area/vtm/santamonica/interior/citymaint/yard
	name = "City Maintenance Yard"
	outdoors = TRUE

/area/vtm/santamonica/interior/carwash
	name = "Car Wash"

/area/vtm/santamonica/interior/metro
	name = "Metro Station"

/area/vtm/santamonica/interior/gambling
	name = "Gambling Den"

/area/vtm/santamonica/junkyard
	name = "Junkyard"
	outdoors = TRUE

/area/vtm/santamonica/interior/tunnels
	name = "Junkyard Tunnels"
	zone_type = ZONE_NO_MASQUERADE

/area/vtm/santamonica/interior/arcade
	name = "Arcade"

/area/vtm/santamonica/interior/selfstorage
	name = "Self Storage Units"

/area/vtm/santamonica/interior/selfstorage/yard
	name = "Self Storage Yard"
	outdoors = TRUE

/area/vtm/santamonica/interior/gym
	name = "Gym"

/area/vtm/santamonica/interior/blackmarket
	name = "Chinatown Underground Market"

/area/vtm/santamonica/interior/rednews
	name = "Red News Office"

// STREETS

/area/vtm/santamonica/street
	name = "Street"
	outdoors = TRUE
	icon_state = "sewer"

/area/vtm/santamonica/street/firstave
	name = "1st Avenue - Main"

/area/vtm/santamonica/street/firstave/outskirts
	name = "1st Avenue - City Outskirts"

/area/vtm/santamonica/street/thirdave
	name = "3rd Avenue"

/area/vtm/santamonica/street/fifthave
	name = "5th Avenue"

/area/vtm/santamonica/street/seventhave
	name = "7th Avenue - Waterfront"

/area/vtm/santamonica/street/secondst
	name = "2nd Street"

/area/vtm/santamonica/street/fourthst
	name = "4th Street"

/area/vtm/santamonica/street/sixthst
	name = "6th Street"

/area/vtm/santamonica/street/eighthst
	name = "8th Street"

/area/vtm/santamonica/street/tenthst
	name = "10th Street"

// TUNNELS

/area/vtm/santamonica/interior/tunnel
	name = "Tunnel"
	ambience_index = AMBIENCE_CITY

/area/vtm/santamonica/interior/tunnel/firstave
	name = "1st Avenue - Northside Tunnel"

/area/vtm/santamonica/interior/tunnel/firstave/south
	name = "1st Avenue - Southside Tunnel"

/area/vtm/santamonica/interior/tunnel/firstave/outskirts
	name = "1st Avenue - City Outskirts Tunnel"

/area/vtm/santamonica/interior/tunnel/railway
	name = "Railway Tunnel"

/area/vtm/santamonica/interior/tunnel/sixthst
	name = "6th Street Tunnel"

/area/vtm/santamonica/interior/tunnel/eighthst
	name = "8th Street Tunnel"

// THE FOREST STUFF

/area/vtm/planetgeneration/woodland/santamonica
	name = "Pacific Heights Forest"

/area/vtm/santamonica/forest
	name = "Pacific Heights Forest"
	outdoors = TRUE
	icon_state = "park"
	ambience_index = AMBIENCE_NATURE
	music_index = MUSIC_FOREST
	zone_type = ZONE_NO_MASQUERADE

/area/vtm/santamonica/interior/ranger
	name = "NPS Ranger Station"
	music_index = MUSIC_FOREST

/area/vtm/santamonica/interior/cabin
	name = "Rental Cabin"
	music_index = MUSIC_FOREST

/area/vtm/santamonica/interior/cave
	name = "Pacific Heights Forest - Caves"
	music_index = MUSIC_FOREST
	sound_environment = SOUND_ENVIRONMENT_CAVE

/area/vtm/santamonica/interior/cave/mineshaft
	name = "Pacific Heights Forest - Condemned Mineshafts"
	music_index = MUSIC_CAERN
	ambience_index = AMBIENCE_NATURE
	sound_environment = SOUND_ENVIRONMENT_CAVE

// TZIM MANSION BUT LESS BREACHY AND WITH A COURTYARD SUBTYPE

/area/vtm/santamonica/interior/oldmansion
	name = "Heritage Listed Mansion"
	icon_state = "old_clan_tzimisce"
	ambience_index = AMBIENCE_OFFICE
	music_index = MUSIC_SAFE

/area/vtm/santamonica/interior/oldmansion/courtyard
	name = "Heritage Listed Mansion - Courtyard"
	outdoors = TRUE

// THE CLUB I HAVENT RENAMED BECAUSE I NEED TO SPRITE A NEW SIGN

/area/vtm/santamonica/interior/nightclub
	name = "DORA Nightclub"
	icon_state = "strip"
	fire_controled = TRUE
	domain = TRUE
	musictracks = list('modular_darkpack/modules/ambience/sounds/music/strip_club.ogg')

/area/vtm/santamonica/interior/nightclub/vip
	name = "DORA Nightclub - Elysium Tier VIP Area"

/area/vtm/santamonica/interior/nightclub/staff
	name = "DORA Nightclub - Staff Area"

// PARKING GARAGE

/area/vtm/santamonica/interior/parking
	name = "Parking Garage - Level 0"

/area/vtm/santamonica/interior/parking/one
	name = "Parking Garage - Level 1"

/area/vtm/santamonica/interior/parking/two
	name = "Parking Garage - Level 2"

/area/vtm/santamonica/interior/parking/three
	name = "Parking Garage - Level 3"

// EVIL AS FUCK SECRET LAIRS

/area/vtm/santamonica/interior/lair
	name = "Sewer"
	zone_type = ZONE_NO_MASQUERADE
	sound_environment = SOUND_ENVIRONMENT_SEWER_PIPE
	ambient_buzz = 'modular_darkpack/modules/ambience/sounds/canalization.ogg'
	ambience_index = AMBIENCE_SEWER
	musictracks = list('modular_darkpack/modules/ambience/sounds/music/nosferatu.ogg', 'modular_darkpack/modules/ambience/sounds/music/enterlair.ogg')
	forced_music = TRUE

/area/vtm/santamonica/interior/lair/sabbat
	domain = TRUE

/area/vtm/santamonica/interior/lair/leopold
	domain = TRUE

/area/vtm/santamonica/interior/lair/baali
	domain = TRUE
