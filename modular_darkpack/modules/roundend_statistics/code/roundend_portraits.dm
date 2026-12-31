/// appearances of characters shown on the roundend report, in order of /datum/mind/var/roundend_portrait_id
GLOBAL_LIST_EMPTY(roundend_portraits)
/// ids of the portraits shown on this round's reports, so we only render those
GLOBAL_LIST_EMPTY(roundend_shown_portraits)
/// flattened faces for the spritesheet, an assoc list of sprite name -> universal icon
GLOBAL_LIST_EMPTY(roundend_portrait_icons)

/datum/mind
	/// index of this mind's appearance in GLOB.roundend_portraits, null if we never saw their body
	var/roundend_portrait_id

/// saves how a body looks for the roundend report - keeps the old look if its disguised, a stolen body or a monstrous form
/datum/mind/proc/update_roundend_portrait(mob/living/carbon/human/body)
	var/static/list/skipped_forms = list(SPECIES_FERA_WAR, SPECIES_FERA_DIRE, SPECIES_FERA_FERAL, SPECIES_ZULO_FORM)
	if(!ishuman(body) || body.real_name != name || (body.dna?.species.id in skipped_forms))
		return
	var/mutable_appearance/portrait = new(body.appearance)
	portrait.dir = SOUTH
	portrait.alpha = 255
	if(roundend_portrait_id)
		GLOB.roundend_portraits[roundend_portrait_id] = portrait
		return
	GLOB.roundend_portraits += portrait
	roundend_portrait_id = length(GLOB.roundend_portraits)

/// html for a character's face - the image itself comes from the roundend_portraits spritesheet
/proc/roundend_portrait(datum/mind/player_mind, mob/living/body)
	if(!player_mind)
		return ""
	var/datum/asset/spritesheet_batched/roundend_portraits/sheet = GLOB.asset_datums[/datum/asset/spritesheet_batched/roundend_portraits]
	if(!sheet)
		player_mind.update_roundend_portrait(body)
	if(!player_mind.roundend_portrait_id)
		return ""
	var/sprite_name = roundend_portrait_sprite(player_mind.roundend_portrait_id)
	if(sheet && !sheet.sprites[sprite_name])
		return ""
	GLOB.roundend_shown_portraits |= player_mind.roundend_portrait_id
	return span_class("roundend_portrait roundend_portraits32x32 [sprite_name]", "")

/// name of a portrait in the spritesheet - has the round id so an older report never shows someone else's face
/proc/roundend_portrait_sprite(portrait_id)
	return "roundend_portrait_[GLOB.round_id]_[portrait_id]"

/// flattened icon of a character's face
/proc/roundend_portrait_icon(portrait_id)
	var/datum/universal_icon/face = get_flat_uni_icon(GLOB.roundend_portraits[portrait_id], SOUTH)
	// big inhands grow the icon, which moves the face
	var/x_offset = 0
	var/y_offset = 0
	for(var/list/transform as anything in face.transform?.transforms)
		if(transform["type"] == RUSTG_ICONFORGE_CROP)
			x_offset += 1 - transform["x1"]
			y_offset += 1 - transform["y1"]
	face.crop(x_offset + 9, y_offset + 17, x_offset + 24, y_offset + 32)
	face.scale(32, 32)
	return face

/// renders every face shown on the roundend reports into one spritesheet
/datum/controller/subsystem/ticker/proc/generate_roundend_portraits()
	for(var/client/player_client as anything in GLOB.clients)
		var/datum/mind/player_mind = roundend_client_mind(player_client)
		roundend_portrait(player_mind, roundend_body(player_mind?.current))
	for(var/portrait_id in GLOB.roundend_shown_portraits)
		GLOB.roundend_portrait_icons[roundend_portrait_sprite(portrait_id)] = roundend_portrait_icon(portrait_id)
		CHECK_TICK
	if(!length(GLOB.roundend_portrait_icons))
		return
	var/datum/asset/spritesheet_batched/roundend_portraits/sheet = load_asset_datum(/datum/asset/spritesheet_batched/roundend_portraits)
	SSasset_loading.dequeue_asset(sheet)
	sheet.realize_spritesheets(yield = TRUE)

/// abstract so it doesnt load at roundstart, theres no faces to show until the round is over
/datum/asset/spritesheet_batched/roundend_portraits
	abstract_type = /datum/asset/spritesheet_batched/roundend_portraits
	name = "roundend_portraits"
	ignore_dir_errors = TRUE

/datum/asset/spritesheet_batched/roundend_portraits/create_spritesheets()
	for(var/sprite_name in GLOB.roundend_portrait_icons)
		insert_icon(sprite_name, GLOB.roundend_portrait_icons[sprite_name])

/// sends the faces to a client and links them to their report - last round's faces if this round isnt over yet
/proc/add_roundend_portraits(datum/browser/report, client/viewer, last_round = FALSE)
	var/datum/asset/spritesheet_batched/roundend_portraits/sheet = GLOB.asset_datums[/datum/asset/spritesheet_batched/roundend_portraits]
	if(sheet?.fully_generated)
		sheet.send(viewer)
		report.add_stylesheet(sheet)
		return
	if(!last_round)
		return
	if(!SSassets.cache["last_roundend_portraits.css"])
		var/css_path = "data/spritesheets/spritesheet_roundend_portraits.css"
		var/png_path = "data/spritesheets/roundend_portraits_32x32.png"
		if(!fexists(css_path) || !fexists(png_path))
			return
		SSassets.transport.register_asset("last_roundend_portraits.png", fcopy_rsc(png_path), rustg_hash_file(RUSTG_HASH_MD5, png_path))
		SSassets.transport.register_asset("last_roundend_portraits.css", fcopy_rsc(css_path), rustg_hash_file(RUSTG_HASH_MD5, css_path))
	SSassets.transport.send_assets(viewer, "last_roundend_portraits.png")
	report.add_stylesheet("last_roundend_portraits")
