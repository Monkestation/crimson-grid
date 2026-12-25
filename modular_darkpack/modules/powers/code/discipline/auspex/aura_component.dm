/datum/atom_hud/data/auspex_aura
	hud_icons = list(AUSPEX_AURA_HUD)

/obj/effect/aura_overlay
	mouse_opacity = MOUSE_OPACITY_TRANSPARENT
	anchored = TRUE
	vis_flags = VIS_INHERIT_PLANE

/particles/smoke/aura
	count = 1024
	spawning = 6
	lifespan = 3 SECONDS
	fade = 2.5 SECONDS
	fadein = 0.5 SECONDS
	gravity = list(0, 0, 0)
	friction = 0.01
	velocity = generator(GEN_SPHERE, 0, 0.5, UNIFORM_RAND)
	drift = list(0, 0, 0)
	position = generator(GEN_BOX, list(-8, -8, 0), list(10, 10, 0), UNIFORM_RAND)
	scale = list(0.75, 0.75)
	grow = 0.015
	color = "#ffffff28"

/datum/component/aura
	// A list of currently selected emotions by the player
	var/current_aura = AURA_INNOCENT
	var/current_emotion_name = AURA_INNOCENT
	/// Not ours, lives in smoke_holders_by_color forever
	var/obj/effect/abstract/shared_particle_holder/aura_smoke
	var/examine_message = ""
	/// Particle color -> smoke holder. Every aura of the same color shares one emitter instead of each mob running its own 1024 particles
	var/static/list/smoke_holders_by_color = list()
	/// Carries every aura sprite as overlays, so the hud image only has two vis_contents to check per tick
	var/obj/effect/aura_overlay/aura_layers

/datum/component/aura/RegisterWithParent()
	. = ..()
	var/mob/parent_mob = parent
	var/datum/atom_hud/data/auspex_aura/target_hud = GLOB.huds[DATA_HUD_AUSPEX_AURAS]
	target_hud.add_atom_to_hud(parent_mob)

	RegisterSignal(parent_mob, COMSIG_MOB_EMOTION_CHANGED, PROC_REF(update_emotions))
	RegisterSignals(parent_mob, list(COMSIG_MOB_UPDATE_AURA, COMSIG_LIVING_GAINED_SPLAT, COMSIG_LIVING_LOSE_SPLAT, SIGNAL_ADDTRAIT(TRAIT_IN_FRENZY), SIGNAL_REMOVETRAIT(TRAIT_IN_FRENZY)), PROC_REF(update_aura))
	RegisterSignal(parent_mob, COMSIG_ATOM_EXAMINE, PROC_REF(on_examine))
	RegisterSignal(parent_mob, COMSIG_MOVABLE_Z_CHANGED, PROC_REF(on_z_changed))
	if(isnpc(parent_mob))
		RegisterSignal(parent_mob, COMSIG_COMBAT_MODE_TOGGLED, PROC_REF(on_combat_mode_toggled))

	update_aura()

/datum/component/aura/UnregisterFromParent()
	var/mob/parent_mob = parent
	var/datum/atom_hud/data/auspex_aura/target_hud = GLOB.huds[DATA_HUD_AUSPEX_AURAS]
	target_hud.remove_atom_from_hud(parent_mob)
	examine_message = ""
	UnregisterSignal(parent_mob, list(COMSIG_MOB_EMOTION_CHANGED, COMSIG_MOB_UPDATE_AURA, COMSIG_LIVING_GAINED_SPLAT, COMSIG_LIVING_LOSE_SPLAT, SIGNAL_ADDTRAIT(TRAIT_IN_FRENZY), SIGNAL_REMOVETRAIT(TRAIT_IN_FRENZY), COMSIG_ATOM_EXAMINE, COMSIG_MOVABLE_Z_CHANGED))
	if(isnpc(parent_mob))
		UnregisterSignal(parent_mob, list(COMSIG_COMBAT_MODE_TOGGLED))
	aura_smoke = null
	QDEL_NULL(aura_layers)
	return ..()

/datum/component/aura/proc/update_emotions(mob/changed_mob, new_emotion)
	SIGNAL_HANDLER

	if(HAS_TRAIT(changed_mob, TRAIT_AURA_OF_CONFIDENCE))
		new_emotion = "Confidence"
	// CRIMSON GRID ADD: DARK THAUMATURGY
	if(HAS_TRAIT(changed_mob, TRAIT_AURA_OF_INFERNO))
		new_emotion = "Corruption"
	// CRIMSON GRID ADD END: DARK THAUMATURGY

	if(current_emotion_name == new_emotion)
		return

	current_emotion_name = new_emotion
	current_aura = GLOB.aura_list_to_color[new_emotion]
	update_aura()

/datum/component/aura/proc/on_z_changed(datum/source, turf/old_turf, turf/new_turf, same_z_layer)
	SIGNAL_HANDLER
	if(!same_z_layer)
		update_aura()

/datum/component/aura/proc/on_combat_mode_toggled(datum/source)
	SIGNAL_HANDLER
	var/mob/living/carbon/human/npc/parent_mob = parent
	if(parent_mob.combat_mode)
		SEND_SIGNAL(parent_mob, COMSIG_MOB_EMOTION_CHANGED, "Angry")
	if(current_emotion_name == AURA_ANGRY && !parent_mob.combat_mode)
		SEND_SIGNAL(parent_mob, COMSIG_MOB_EMOTION_CHANGED, "Innocent")


/datum/component/aura/proc/on_examine(datum/source, mob/user, list/examine_list)
	SIGNAL_HANDLER
	var/datum/atom_hud/data/auspex_aura/auspex_hud = GLOB.huds[DATA_HUD_AUSPEX_AURAS]
	if(!(user in auspex_hud.hud_users_all_z_levels))
		return
	update_examine_message(null)
	if(!examine_message)
		return
	examine_list += examine_message

/datum/component/aura/proc/update_examine_message(mutable_appearance/aura_appearance)
	var/mob/parent_mob = parent

	if(HAS_TRAIT(parent_mob, TRAIT_AURA_OF_CONFIDENCE))
		examine_message = "[parent_mob.p_Their()] aura is swamped in so much superiority nothing else can be made out."
		return

	// CRIMSON GRID ADD END: DARK THAUMATURGY
	if(HAS_TRAIT(parent_mob, TRAIT_AURA_OF_INFERNO))
		examine_message = "[parent_mob.p_Their()] aura has obvious balefire stains."
		return
	// CRIMSON GRID ADD END: DARK THAUMATURGY

	switch(current_emotion_name)
		if(AURA_AFRAID)
			examine_message = "[parent_mob.p_Their()] aura burns a bright orange, tense and flickering at the edges."
		if(AURA_CONFIDENCE)
			examine_message = "[parent_mob.p_Their()] aura radiates a confident yellow."
		if(AURA_AGGRESSIVE)
			examine_message = "[parent_mob.p_Their()] aura radiates a deep purple, pulsing like an engine."
		if(AURA_ANGRY)
			examine_message = "[parent_mob.p_Their()] aura blazes a fierce red, hot and agitated."
		if(AURA_BITTER)
			examine_message = "[parent_mob.p_Their()] aura settles in a muddy brown, murky and stagnant."
		if(AURA_CALM)
			examine_message = "[parent_mob.p_Their()] aura glows a soft blue, steady and unhurried."
		if(AURA_COMPASSIONATE)
			examine_message = "[parent_mob.p_Their()] aura shines a warm pink, open and gentle."
		if(AURA_CONSERVATIVE)
			examine_message = "[parent_mob.p_Their()] aura holds a muted lavender, contained and composed."
		if(AURA_DEPRESSED)
			examine_message = "[parent_mob.p_Their()] aura fades to a dull gray, thin and sluggish."
		if(AURA_DESIROUS)
			examine_message = "[parent_mob.p_Their()] aura smolders a deep red, heavy and pulling."
		if(AURA_DISTRUSTFUL)
			examine_message = "[parent_mob.p_Their()] aura flickers a pale green, guarded and watchful."
		if(AURA_ENVIOUS)
			examine_message = "[parent_mob.p_Their()] aura coils a dark green, tight and covetous."
		if(AURA_EXCITED)
			examine_message = "[parent_mob.p_Their()] aura crackles with violet, quick and restless."
		if(AURA_GENEROUS)
			examine_message = "[parent_mob.p_Their()] aura blooms a soft rose, warm and outward-reaching."
		if(AURA_HAPPY)
			examine_message = "[parent_mob.p_Their()] aura shines a vivid vermillion, bright and expansive."
		if(AURA_HATEFUL)
			examine_message = "[parent_mob.p_Their()] aura darkens to black, heavy and oppressive."
		if(AURA_IDEALISTIC)
			examine_message = "[parent_mob.p_Their()] aura gleams a bright yellow, clear and radiant."
		if(AURA_INNOCENT)
			examine_message = "[parent_mob.p_Their()] aura glows a clean white, simple and unguarded."
		if(AURA_LOVESTRUCK)
			examine_message = "[parent_mob.p_Their()] aura pulses a warm blue, soft and yearning."
		if(AURA_OBSESSED)
			examine_message = "[parent_mob.p_Their()] aura burns a steady green, fixed and unyielding."
		if(AURA_SAD)
			examine_message = "[parent_mob.p_Their()] aura dims to a pale silver, quiet and withdrawn."
		if(AURA_SPIRITUAL)
			examine_message = "[parent_mob.p_Their()] aura shimmers gold, with a ghostly hue."
		if(AURA_SUSPICIOUS)
			examine_message = "[parent_mob.p_Their()] aura shifts a dark blue, restless and searching."
		if(AURA_ANXIOUS)
			examine_message = "[parent_mob.p_Their()] aura appears scrambled, like static or white noise."
		if(AURA_CONFUSED)
			examine_message = "[parent_mob.p_Their()] aura shifts between mottled, flickering colors."
		if(AURA_DAYDREAMING)
			examine_message = "[parent_mob.p_Their()] aura flickers with sharp, slow colors."
		if(AURA_PSYCHOTIC)
			examine_message = "[parent_mob.p_Their()] aura swirls with hypnotic, fast colors."
		else
			examine_message = ""
	var/quality = GLOB.emotion_to_quality[current_emotion_name]
	if(examine_message && quality)
		examine_message += " You sense [quality]."
	examine_message += "\n \n" // makes the below stand out more
	if(HAS_TRAIT(parent_mob, TRAIT_DIABLERIE) && !HAS_TRAIT(parent_mob, TRAIT_HIDDEN_DIABLERIE))
		examine_message += "Black veins pulse through [parent_mob.p_their()] aura."
	if(HAS_TRAIT(parent_mob, TRAIT_FRENETIC_AURA))
		examine_message += "[parent_mob.p_Their()] aura appears especially energetic."

	if(has_pale_aura(parent_mob))
		examine_message += "[parent_mob.p_Their()] aura colors appear pale."
	else if(has_pale_blotches(parent_mob))
		examine_message += "Pale blotches mark [parent_mob.p_their()] aura."

	if(isavatar(parent_mob))
		examine_message += "[parent_mob.p_Their()] aura is weak and intermittent, fading in and out."

/datum/component/aura/proc/update_aura()
	SIGNAL_HANDLER

	var/mob/parent_mob = parent
	var/image/holder = parent_mob.hud_list[AUSPEX_AURA_HUD]
	if(!holder)
		holder = new
	SET_PLANE_EXPLICIT(holder, ABOVE_LIGHTING_PLANE, parent_mob)
	var/mutable_appearance/aura_appearance
	if(parent_mob.heart_is_beating())
		aura_appearance = mutable_appearance('modular_darkpack/modules/powers/icons/auras.dmi', "aura", ABOVE_MOB_LAYER, parent_mob, ABOVE_GAME_PLANE)
	else
		aura_appearance = mutable_appearance('modular_darkpack/modules/powers/icons/auras.dmi', "aura_dead", ABOVE_MOB_LAYER, parent_mob, ABOVE_GAME_PLANE)

	update_aura_colors(aura_appearance, holder)
	update_aura_overlays(aura_appearance, holder)
	update_aura_filters(aura_appearance, holder)
	update_examine_message(aura_appearance)

/datum/component/aura/proc/is_color(input_text)
	if(findtext(input_text, GLOB.is_color))
		return TRUE
	return FALSE

/datum/component/aura/proc/update_aura_colors(mutable_appearance/aura_appearance, image/holder)
	var/output_color
	if(is_color(current_aura))
		output_color = current_aura
	else
		output_color = null

	aura_appearance.color = output_color

	var/smoke_color = output_color ? (output_color + pick("20","30")) : "#ffffff09"
	aura_smoke = smoke_holders_by_color[smoke_color]
	if(!aura_smoke)
		aura_smoke = new /obj/effect/abstract/shared_particle_holder(null, /particles/smoke/aura)
		aura_smoke.blend_mode = BLEND_ADD
		aura_smoke.add_filter("particle_blur", 1, gauss_blur_filter(size = 8))
		aura_smoke.particles.color = smoke_color
		smoke_holders_by_color[smoke_color] = aura_smoke

	holder.icon = null
	holder.icon_state = null
	holder.color = null

	var/mob/parent_mob = parent
	if(HAS_TRAIT(parent_mob, TRAIT_AURA_OF_CONFIDENCE))
		return

	if(output_color && has_pale_aura(parent_mob))
		var/list/hsv_color_value = rgb2hsv(output_color)
		hsv_color_value[2] = hsv_color_value[2] * 0.7 // Reduce saturation for kindred
		aura_appearance.color = hsv2rgb(hsv_color_value)

	if(HAS_TRAIT(parent_mob, TRAIT_FRENETIC_AURA))
		var/list/hsv_color_value = rgb2hsv(aura_appearance.color || "#ffffff")
		hsv_color_value[2] = hsv_color_value[2] * 1.5 // Way brighter for shapeshifters
		aura_appearance.color = hsv2rgb(hsv_color_value)
		aura_appearance.icon_state = "old_aura_bright"


/datum/component/aura/proc/update_aura_overlays(mutable_appearance/aura_appearance, image/holder)
	// overlays on the hud image itself would click as the mob, so they ride on one mouse-transparent obj instead
	if(!aura_layers)
		aura_layers = new(null)
	holder.vis_contents = list(aura_smoke, aura_layers)
	var/mob/parent_mob = parent
	var/aura_state = aura_appearance.icon_state || "aura"

	var/mutable_appearance/glow = mutable_appearance('modular_darkpack/modules/powers/icons/auras.dmi', aura_state, ABOVE_MOB_LAYER - 0.01, alpha = 20)
	glow.color = aura_appearance.color
	glow.filters = filter(type = "blur", size = 12)

	var/mutable_appearance/base = mutable_appearance('modular_darkpack/modules/powers/icons/auras.dmi', aura_state, ABOVE_MOB_LAYER, alpha = 175)
	base.color = aura_appearance.color
	base.transform = matrix(0.8, MATRIX_SCALE)

	var/mutable_appearance/classic = mutable_appearance('modular_darkpack/modules/powers/icons/auras.dmi', "old_aura", ABOVE_MOB_LAYER + 4.03)
	classic.color = aura_appearance.color
	var/matrix/classic_aura_transform = matrix()
	classic_aura_transform.Scale(pick(0.65, 0.75), 1)
	classic.transform = classic_aura_transform

	var/mutable_appearance/smoke = mutable_appearance('modular_darkpack/modules/powers/icons/auras.dmi', "smoke", ABOVE_MOB_LAYER + 4.01, alpha = 50)
	smoke.color = aura_appearance.color
	var/matrix/smoke_transform = matrix()
	smoke_transform.Scale(1, pick(1.25, 1.5))
	smoke.transform = smoke_transform

	holder.alpha = isavatar(parent_mob) ? 128 : 255

	var/list/layers = list(glow, base, classic, smoke)
	if(HAS_TRAIT(parent_mob, TRAIT_AURA_OF_CONFIDENCE))
		aura_layers.overlays = layers
		return

	if(HAS_TRAIT(parent_mob, TRAIT_DIABLERIE) && !HAS_TRAIT(parent_mob, TRAIT_HIDDEN_DIABLERIE))
		layers += mutable_appearance('modular_darkpack/modules/powers/icons/auras.dmi', "diab", ABOVE_MOB_LAYER + 1, parent_mob, ABOVE_GAME_PLANE)
		classic.color = "#1717178b"

	if(current_aura == AURA_ANXIOUS)
		var/static/icon/static_icon
		if(!static_icon)
			static_icon = getStaticIcon(icon('modular_darkpack/modules/powers/icons/auras.dmi', "old_aura"))
		layers += mutable_appearance(static_icon, "old_aura", ABOVE_MOB_LAYER + 2, alpha = 150, appearance_flags = RESET_COLOR)

	if(has_pale_blotches(parent_mob))
		var/list/hsv_color_value = rgb2hsv(aura_appearance.color || "#ffffff")
		hsv_color_value[2] = hsv_color_value[2] * 0.7 // Reduce saturation for ghouls
		smoke.color = hsv2rgb(hsv_color_value)
		classic.icon_state = "old_aura_ghoul"

	aura_layers.overlays = layers


/datum/component/aura/proc/update_aura_filters(mutable_appearance/aura_appearance, image/holder)
	remove_wibbly_filters(holder)
	apply_wibbly_filters(holder)
	holder.add_filter("aura_glow", 1, gauss_blur_filter(size = 2))

/datum/component/aura/proc/has_pale_aura(mob/parent_mob)
	if(HAS_TRAIT(parent, TRAIT_PALE_AURA) && !HAS_TRAIT(parent, TRAIT_DECEPTIVE_AURA))
		if(get_kindred_splat(parent_mob))
			var/mob/living/carbon/human/lick = parent_mob
			var/datum/st_stat/morality_path/morality/stat_morality = lick.storyteller_stats[STAT_MORALITY]
			var/alignment = stat_morality?.morality_path?.alignment
			if(alignment != MORALITY_HUMANITY) // non-humanity licks have standard kindred auras that give them away // Also catches a null value.
				return TRUE

		return TRUE

/datum/component/aura/proc/has_pale_blotches(mob/parent_mob)
	if(!HAS_TRAIT(parent_mob, TRAIT_PALE_AURA) && get_ghoul_splat(parent_mob))
		return TRUE


/mob/proc/heart_is_beating()
	return FALSE

/mob/living/heart_is_beating()
	if(stat == DEAD)
		return FALSE

	return TRUE

/mob/living/carbon/human/heart_is_beating()
	var/obj/item/organ/heart/beating_heart = get_organ_slot(ORGAN_SLOT_HEART)
	if(!istype(beating_heart) || !(beating_heart.is_beating()))
		return FALSE

	// high humanity kindred OR kindred with blush of health avoid getting the still heart. in auspex, their hearts will instead show like humans; beating!
	if(get_kindred_splat(src))
		var/datum/st_stat/morality_path/morality/stat_morality = storyteller_stats[STAT_MORALITY]
		if((stat_morality?.morality_path?.alignment != MORALITY_HUMANITY || stat_morality?.get_score() < 5) && !HAS_TRAIT(src, TRAIT_BLUSH_OF_HEALTH))
			return FALSE

	return TRUE
