/obj/structure/chair/comfy/darkpack/airplane
	name = "airplane seat"
	desc = "Economy class. Your knees already hurt. The seatbelt is the only thing keeping you off the ceiling when the turbulence hits."
	icon_state = "comfy_blue"

/obj/structure/chair/comfy/darkpack/airplane/business
	name = "business class seat"
	desc = "Wider, softer, and it reclines a whole extra inch. Still has a seatbelt."
	icon_state = "comfy_dark"

/obj/structure/chair/comfy/darkpack/airplane/first_class
	name = "first class seat"
	desc = "A plush leather throne with more legroom than most apartments. The seatbelt is still mandatory."
	icon_state = "comfy_red"

/obj/structure/chair/comfy/darkpack/airplane/buckle_feedback(mob/living/being_buckled, mob/buckler)
	if(being_buckled == buckler)
		being_buckled.visible_message(
			span_notice("[buckler] fastens [buckler.p_their()] seatbelt."),
			span_notice("You fasten your seatbelt."),
			span_hear("You hear a seatbelt click."),
		)
	else
		being_buckled.visible_message(
			span_warning("[buckler] fastens [being_buckled]'s seatbelt!"),
			span_warning("[buckler] fastens your seatbelt!"),
			span_hear("You hear a seatbelt click."),
		)
