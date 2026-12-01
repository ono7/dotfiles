## macos fix

this is needed so that macos does not put cores to sleep on apple silicon

~/.local/bin

```bash

#!/bin/sh
set -eu

# NOTE(jlima): Scope Metal HUD env vars to the WoW process only instead of
# polluting the global macOS launchd session environment for other apps.
export MTL_HUD_ENABLED=1
export MTL_HUD_ALIGNMENT=bottomright
export MTL_HUD_ELEMENTS=fps
export MTL_HUD_SCALE=0.1
unset MTL_HUD_SCALE_FACTOR

exec open -na "/Applications/World of Warcraft/_forever_/World of Warcraft.app"

```
