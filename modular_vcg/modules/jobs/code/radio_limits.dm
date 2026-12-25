// Radios are limited to the 'security' roles of non-police/clinic factions to avoid total coverage and radio creep.
// Everyone else calls, texts and arranges meetings like a normal person.

// Camarilla - Only Sheriff and their Hounds should have radios. Malk Primo is in clinic so untouched.

/datum/outfit/job/vampire/prince
	ears = null

/datum/outfit/job/vampire/clerk
	ears = null

/datum/outfit/job/vampire/harpy
	ears = null

/datum/outfit/job/vampire/banuprim // Gives them a police radio, one mapped police radio is removed from the Banu haven in exchange.
	ears = /obj/item/radio/headset/darkpack/police

/datum/outfit/job/vampire/lasombraprim
	ears = null

/datum/outfit/job/vampire/nosferatu
	ears = null

/datum/outfit/job/vampire/toreador
	ears = null

/datum/outfit/job/vampire/ventrue
	ears = null

// Brujah Primogen is a CG addition and is changed in modular_vcg/modules/jobs/code/camarilla/primogens/brujah.dm.

// Anarchs - Only Baron and Bruisers get radios. Anarchs is a smaller faction and there is no intermediate leadership role; the Baron tends to lead directly.

/datum/outfit/job/vampire/sweeper
	ears = null

/datum/outfit/job/vampire/emissary
	ears = null

// Endron - Only Security Agent, Chief of Security and IAA get radios.

// Endron jobs are CG additions and are changed in:
// modular_vcg/modules/jobs/code/pentex/branch_lead.dm
// modular_vcg/modules/jobs/code/pentex/executive.dm
// modular_vcg/modules/jobs/code/pentex/employee.dm
