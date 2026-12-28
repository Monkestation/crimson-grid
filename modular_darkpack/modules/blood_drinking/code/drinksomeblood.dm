/mob/living/carbon/human/proc/drinksomeblood(mob/living/drunk_from, first_drink = FALSE)
	COOLDOWN_START(src, drinkblood_use_cd, 3 SECONDS)
	update_drinking_overlay(drunk_from)
	if(!HAS_TRAIT(src, TRAIT_PAINFUL_VAMPIRE_KISS))
		drunk_from.apply_status_effect(/datum/status_effect/kissed)

	if(HAS_TRAIT(src, TRAIT_VICTIM_OF_THE_MASQUERADE))
		var/datum/quirk/darkpack/victim_of_the_masquerade/votm = src.get_quirk(/datum/quirk/darkpack/victim_of_the_masquerade)
		if(votm)
			if(!votm.victim_of_the_masquerade_roll)
				votm.victim_of_the_masquerade_roll = new()
			var/result = votm.victim_of_the_masquerade_roll.st_roll(src, drunk_from)
			if(result != ROLL_SUCCESS)
				to_chat(src, span_warning("No... this isn't real. I can't be doing this...!"))
				SEND_SOUND(src, sound('modular_darkpack/modules/blood_drinking/sounds/need_blood.ogg', volume = 75))
				Unconscious(5 SECONDS)
				SEND_SIGNAL(src, COMSIG_PATH_HIT, -1, 0, FALSE)
				remove_drinking_overlay(drunk_from)
				return

	var/intentional_feeding = FALSE
	if(HAS_TRAIT(src, TRAIT_GOLCONDA))
		if(!first_drink && (drunk_from.blood_volume < BLOOD_VOLUME_SAFE))
			remove_drinking_overlay(drunk_from)
			return
		else
			intentional_feeding = (first_drink && (drunk_from.blood_volume < BLOOD_VOLUME_SAFE))

	if(HAS_TRAIT(src, TRAIT_BLOODY_SUCKER))
		src.emote("moan")
		Immobilize(30, TRUE)

	if(isnpc(drunk_from))
		var/mob/living/carbon/human/npc/NPC = drunk_from
		NPC.danger_source = null
		drunk_from.Stun(40) //NPCs don't get to resist

	if(drunk_from.blood_volume <= BLOOD_VOLUME_BAD)
		to_chat(src, span_warning("Your victim's heart beats only weakly. Death comes for them."))

	//Check if we can drink this person to death
	if(drunk_from.bloodpool <= 0 && !check_can_drink_dry(drunk_from))
		remove_drinking_overlay(drunk_from)
		return

	if(drunk_from.bloodpool <= 1 && drunk_from.maxbloodpool > 1)
		to_chat(src, span_warning("You feel small amount of <b>BLOOD</b> in your victim."))

	if(!do_after(src, 3 SECONDS, target = drunk_from, timed_action_flags = NONE, show_progress = FALSE))
		remove_drinking_overlay(drunk_from)
		if(!(SEND_SIGNAL(drunk_from, COMSIG_MOB_VAMPIRE_SUCKED, drunk_from) & COMPONENT_RESIST_VAMPIRE_KISS))
			drunk_from.apply_status_effect(/datum/status_effect/kissed)
		return

	drunk_from.adjust_blood_pool(-1)
	SEND_SIGNAL(src, COMSIG_MASQUERADE_VIOLATION)
	suckbar.icon_state = "[round(14*(drunk_from.bloodpool/drunk_from.maxbloodpool))]"

	if(ishuman(drunk_from))
		var/mob/living/carbon/human/H = drunk_from
		if(!get_kindred_splat(drunk_from))
			H.blood_volume = max(H.blood_volume-50, 150)

		siphon_victim_chems(H) // CRIMSON EDIT CHANGE - bloodstream
		if(H.reagents)
			if(length(H.reagents.reagent_list))
				if(prob(50))
					H.reagents.trans_to(src, min(10, H.reagents.total_volume), transferred_by = drunk_from, methods = INGEST)

	if(HAS_TRAIT(src, TRAIT_PAINFUL_VAMPIRE_KISS))
		drunk_from.adjust_brute_loss(20, TRUE)

	//Ventrue can suck on normal people, but not homeless people and animals.
	//BLOOD_QUALITY_LOV - 1, BLOOD_QUALITY_NORMAL - 2, BLOOD_QUALITY_HIGH - 3. Blue blood gives +1 to suction
	if(HAS_TRAIT(src, TRAIT_FEEDING_RESTRICTION) && drunk_from.bloodquality < BLOOD_QUALITY_NORMAL)
		to_chat(src, span_warning("You are too privileged to drink that awful <b>BLOOD</b>. Go get something better."))
		visible_message(span_danger("[src] throws up!"), span_userdanger("You throw up!"))
		playsound(get_turf(src), 'modular_darkpack/modules/deprecated/sounds/vomit.ogg', 75, TRUE)
		if(isturf(loc))
			add_splatter_floor(loc)
		remove_drinking_overlay(drunk_from)
		return

	if(get_kindred_splat(drunk_from))
		to_chat(src, span_userdanger("[drunk_from]'s blood tastes HEAVENLY..."))
		adjust_brute_loss(-25, TRUE)
		adjust_fire_loss(-25, TRUE)
	else
		to_chat(src, span_warning("You sip some <b>BLOOD</b> from your victim. It feels good."))

	var/drink_mod = calculate_drink_modifier(drunk_from)

	if(drink_mod)
		var/blood_gained = drink_mod*max(1, drunk_from.bloodquality-1)
		adjust_blood_pool(blood_gained)
		mind?.add_round_stat(ROUND_STAT_BLOOD_DRUNK, blood_gained)
		adjust_brute_loss(-10, TRUE)
		adjust_fire_loss(-10, TRUE)
		update_damage_overlays()
		update_health_hud()
		add_mood_event("did kissing", /datum/mood_event/did_kiss) // CRIMSON EDIT ADD - vamp bite mood
	if(drunk_from.bloodpool <= 0)
		handle_drink_dry(drunk_from)
		remove_drinking_overlay(drunk_from)
		return

	if(grab_state >= GRAB_PASSIVE)
		stop_sound_channel(CHANNEL_BLOOD)
		drinksomeblood(drunk_from, intentional_feeding)

// CRIMSON EDIT ADD START - vamp bite mood
/datum/mood_event/did_kiss
	description = "Drinking blood from a body makes me feel euphoric."
	mood_change = 50
	timeout = 5 MINUTES
// CRIMSON EDIT ADD END - vamp bite mood

// CRIMSON EDIT ADD - Bloodstream
/// How much of the victim's chems we pull per sip.
#define SIPHON_CHEM_AMOUNT 5
/// How much blood we put in our stomach per sip.
#define SIPHON_BLOOD_AMOUNT 2

/// Moves some blood and a share of the victim's chems into our stomach (or our bloodstream if we have no stomach).
/mob/living/carbon/human/proc/siphon_victim_chems(mob/living/carbon/human/victim)
	var/obj/item/organ/stomach/belly = get_organ_slot(ORGAN_SLOT_STOMACH)
	var/datum/reagents/destination = belly?.reagents || reagents
	if(!destination)
		return

	// The blood itself, so there's something in the stomach to process later
	destination.add_reagent(/datum/reagent/blood, SIPHON_BLOOD_AMOUNT)

	//slurp
	if(victim.reagents?.total_volume)
		victim.reagents.trans_to(destination, min(SIPHON_CHEM_AMOUNT, victim.reagents.total_volume), transferred_by = src, methods = INGEST)

#undef SIPHON_CHEM_AMOUNT
#undef SIPHON_BLOOD_AMOUNT

/// Whether we should metabolize reagents despite being liverless.
/mob/living/carbon/proc/processes_reagents_liverless()
	if(!HAS_TRAIT(src, TRAIT_FED_CHEM_PROCESSING))
		return FALSE
	var/obj/item/organ/stomach/belly = get_organ_slot(ORGAN_SLOT_STOMACH)
	if(belly?.reagents?.has_reagent(/datum/reagent/blood))
		return TRUE
	return !!reagents?.has_reagent(/datum/reagent/blood)

/datum/reagent/blood/compute_metabolization(mob/living/carbon/affected_mob, seconds_per_tick)
	var/metabolizing_out = metabolization_rate * seconds_per_tick
	if(HAS_TRAIT(affected_mob, TRAIT_FED_CHEM_PROCESSING))
		metabolizing_out = 0.75 * REAGENTS_METABOLISM * seconds_per_tick
	if(!(chemical_flags & REAGENT_UNAFFECTED_BY_METABOLISM))
		if(chemical_flags & REAGENT_REVERSE_METABOLISM)
			metabolizing_out /= affected_mob.metabolism_efficiency
		else
			metabolizing_out *= affected_mob.metabolism_efficiency

	if(!metabolizing)
		metabolizing = TRUE
		on_mob_metabolize(affected_mob)

	return min(metabolizing_out, volume)

//CRIMSON GRID END -BLOOD STREAM
