/// appearances of characters shown on the roundend report, in order of /datum/mind/var/roundend_portrait_id
GLOBAL_LIST_EMPTY(roundend_portraits)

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

/// html for a character's face - the image itself comes from roundend_portrait_styles()
/proc/roundend_portrait(datum/mind/player_mind, mob/living/body)
	if(!player_mind)
		return ""
	player_mind.update_roundend_portrait(body)
	if(!player_mind.roundend_portrait_id)
		return ""
	return span_class("roundend_portrait roundend_portrait_[player_mind.roundend_portrait_id]", "")

/// css with a single face - flattening icons is slow, so we only do each one once
/proc/roundend_portrait_style(portrait_id)
	var/static/alist/portrait_styles = alist()
	if(!portrait_styles[portrait_id])
		var/icon/face = getFlatIcon(GLOB.roundend_portraits[portrait_id], no_anim = TRUE)
		// big inhands grow the icon evenly on every side
		var/x_offset = (face.Width() - ICON_SIZE_X) / 2
		var/y_offset = (face.Height() - ICON_SIZE_Y) / 2
		face.Crop(x_offset + 9, y_offset + 17, x_offset + 24, y_offset + 32)
		portrait_styles[portrait_id] = ".roundend_portrait_[portrait_id] { background-image: url(data:image/png;base64,[icon2base64(face)]); }"
	return portrait_styles[portrait_id]

/// css with the face of every character shown in a report
/datum/controller/subsystem/ticker/proc/roundend_portrait_styles(report)
	var/list/styles = list()
	for(var/portrait_id in 1 to length(GLOB.roundend_portraits))
		if(!findtext(report, "roundend_portrait_[portrait_id]'"))
			continue
		styles += roundend_portrait_style(portrait_id)
		CHECK_TICK
	return length(styles) ? "<style>[styles.Join()]</style>" : ""
