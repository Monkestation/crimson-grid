## Airplane

Module ID: AIRPLANE

### Description:

An airplane for admin events, loaded with Load/Jump Lazy Template, plus an optional airport terminal.
Includes the fuselage walls, an open sky that works like a chasm (falling out of the plane deletes the body, like any chasm on a reserved level), airplane seats, the seatbelt sign,
complimentary pretzels and cookies, and turbulence every 30 minutes that throws anyone who is not buckled.
Admins can trigger or tune the turbulence with the Airplane Turbulence verb.

The airplane map has three levels and, as in every lazy template, they go from the top down:
z1 is the upper deck, z2 the main deck and z3 the cargo hold.

### TG Proc/File Changes:

- `code/__DEFINES/lazy_templates.dm`: `LAZY_TEMPLATE_KEY_LIST_ALL`
- `code/modules/mapping/space_management/space_reservation.dm`: `/datum/turf_reservation/proc/get_turf_below`, `/datum/turf_reservation/proc/calculate_turf_bounds_information`
- `code/datums/components/chasm.dm`: `forbidden_types`, `/datum/component/chasm/proc/drop`, `/obj/effect/abstract/chasm_storage/Entered`

### Modular Overrides:

- N/A

### Defines:

- `code/__DEFINES/~~crimson_defines/airplane.dm`: `LAZY_TEMPLATE_KEY_AIRPLANE`, `LAZY_TEMPLATE_KEY_AIRPORT_TERMINAL`

### Included files that are not contained in this module:

- `_maps/templates/lazy_templates/airplane.dmm`
- `_maps/templates/lazy_templates/airport_terminal.dmm`

### Credits:

Siff. The fuselage, tiled and wood walls are the tgstation Wallening walls (tgstation/tgstation#85491) cut into the darkpack wall and frill format.
