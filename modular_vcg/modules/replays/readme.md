## Replays

Module ID: REPLAYS

### Description:

Records every round into `data/replay/round-<round id>.replay` (`<unix time>.replay` with no
database), with the chat log, so it can be watched again later in byond-re's replay viewer. Hiding
ckeys is the `REPLAY_CKEY_KEY` config entry. Admins with +DEBUG get three verbs: start, stop and
status.

The compiled icons go into `data/replay/icons.pack`, one file every round shares, and a round holds
a short pointer in place of each icon the pack already has. A round recorded this way opens only in
byond-re's `replay-native` viewer, with the pack beside it.

`replay_recorder.dll` and `libreplay_recorder.so` sit at the repo root. byond-re's
`crates/replay-recorder/build_production.ps1 -Tree <this repo>` builds both. `code/replay_recorder.dm`
is a copy of byond-re's `crates/replay-recorder/replay_recorder.dm`: copy it again when the
libraries change.

The recorder's library has a copy of byond-tracy linked in, and this module never starts it. When
dmeow is loaded with its own byond-tracy, the recorder's tick shows up in dmeow's capture. Never
call `auxtools_init` on the recorder's library beside dmeow: both copies install the same hooks.

The recorder only runs on BYOND 516.1687 and refuses anything else, so `dependencies.sh` and
`.tgs.yml` pin that build.

Chat sent with `confidential = TRUE` is left out of recordings. So is chat written straight to a
client with `<<` or `SEND_TEXT` instead of `to_chat`.

### TG Proc/File Changes:

- `dependencies.sh`, `.tgs.yml`: BYOND 516.1687
- `.gitignore`: tracks `libreplay_recorder.so`
- `code/__DEFINES/chat.dm`: `debug_admins` is confidential
- `code/__HELPERS/mobs.dm`
  - `/proc/deadchat_broadcast()`: admin-only messages are confidential
- `code/__HELPERS/priority_announce.dm`
  - `/proc/dispatch_announcement_to_players()`: records one copy for everyone
- `code/controllers/failsafe.dm`
  - `/datum/controller/failsafe/proc/Loop()`, `/proc/recover_all_SS_and_recreate_master()`, `/proc/delete_all_SS_and_recreate_master()`: admin messages are confidential
- `code/controllers/master.dm`
  - `/datum/controller/master/Recover()`: admin message is confidential
- `code/controllers/subsystem/chat.dm`
  - `/datum/controller/subsystem/chat/proc/queue()`, `proc/send_immediate()`: record chat that is not confidential
- `code/controllers/subsystem/ticker.dm`
  - `/datum/controller/subsystem/ticker/proc/display_roundstart_logout_report()`: confidential
- `code/game/objects/items/charter.dm`: rename request to admins is confidential
- `code/game/world.dm`
  - `/world/New()`: starts recording
  - `/world/Reboot()`, `/world/Del()`: stops recording
- `code/modules/admin/verbs/adminhelp.dm`
  - `/datum/admin_help/proc/send_message_to_tgs()`: urgent notice is confidential
- `code/modules/asset_cache/transports/asset_transport.dm`
  - `/datum/asset_transport/proc/register_asset()`: tells the recorder each asset's URL
- `code/modules/client/client_procs.dm`
  - `/client/New()`, `/client/Destroy()`: login and logout events
- `code/modules/client/verbs/ooc.dm`
  - `ooc`: stealthed-admin lines are confidential, records one copy for everyone
- `code/modules/mob/login.dm`
  - `/mob/Login()`: which mob a client controls
- `code/modules/shuttle/shuttle_consoles/shuttle_console.dm`: shuttle request to admins is confidential
- `code/modules/tgchat/to_chat.dm`
  - `/proc/to_chat_immediate()`, `/proc/to_chat()`: pass `confidential` on
- `modular_darkpack/modules/looc/code/verbs.dm`: admin LOOC copies are confidential
- `modular_darkpack/modules/mentor/code/ahelp_reject.dm`, `mentor.dm`, `mentorpm.dm`: staff-only messages are confidential
- `config/config.txt`: `REPLAY_CKEY_KEY`

### Modular Overrides:

- `modular_vcg/master_files/code/modules/mob/living/carbon/human/human_helpers.dm`
  - `/mob/living/carbon/human/update_visible_name()`: the replay viewer shows the real name, not the description
- `modular_vcg/master_files/code/modules/mob/mob.dm`
  - `/mob/living/carbon/human/fully_replace_character_name()`: same, after a rename

### Defines:

- N/A

### Included files that are not contained in this module:

- `replay_recorder.dll`, `libreplay_recorder.so` at the repo root

### Credits:

Lucy
