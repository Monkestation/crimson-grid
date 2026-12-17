/obj/structure/chair/comfy/shuttle/airplane
	name = "airplane seat"
	desc = "Economy class. Your knees already hurt. The seatbelt is the only thing keeping you off the ceiling when the turbulence hits."

/obj/structure/chair/comfy/shuttle/airplane/business
	name = "business class seat"
	desc = "Wider, softer, and it reclines a whole extra inch. Still has a seatbelt."
	color = "#7f8fc0"

/obj/structure/chair/comfy/shuttle/airplane/first_class
	name = "first class seat"
	desc = "A plush leather throne with more legroom than most apartments. The seatbelt is still mandatory."
	color = "#c07070"

/obj/structure/chair/comfy/shuttle/airplane/buckle_feedback(mob/living/being_buckled, mob/buckler)
	if(being_buckled == buckler)
		being_buckled.visible_message(
			span_notice("[buckler] sits down on [src] and fastens [buckler.p_their()] seatbelt."),
			span_notice("You sit down on [src] and fasten your seatbelt."),
			visible_message_flags = ALWAYS_SHOW_SELF_MESSAGE,
		)
	else
		being_buckled.visible_message(
			span_notice("[buckler] sits [being_buckled] down on [src] and fastens [being_buckled.p_their()] seatbelt."),
			span_notice("[buckler] sits you down on [src] and fastens your seatbelt."),
			visible_message_flags = ALWAYS_SHOW_SELF_MESSAGE,
		)

/obj/structure/chair/comfy/shuttle/airplane/unbuckle_feedback(mob/living/being_unbuckled, mob/unbuckler)
	if(being_unbuckled == unbuckler)
		being_unbuckled.visible_message(
			span_notice("[unbuckler] unfastens [unbuckler.p_their()] seatbelt and stands up from [src]."),
			span_notice("You unfasten your seatbelt and stand up from [src]."),
			visible_message_flags = ALWAYS_SHOW_SELF_MESSAGE,
		)
	else
		being_unbuckled.visible_message(
			span_notice("[unbuckler] unfastens [being_unbuckled]'s seatbelt, standing [being_unbuckled.p_them()] up from [src]."),
			span_notice("[unbuckler] unfastens your seatbelt, standing you up from [src]."),
			visible_message_flags = ALWAYS_SHOW_SELF_MESSAGE,
		)
