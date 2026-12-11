#!/bin/sh
# Per-user Umbriel config: Noctalia autostart, terminal on Mod+Return (default konsole).
set -e
TERM_APP="${1:-konsole}"
F="${XDG_CONFIG_HOME:-$HOME/.config}/umbriel/config.toml"
mkdir -p "$(dirname "$F")"
[ -f "$F" ] || cp /usr/share/umbriel/config.toml "$F"
sed -i 's/^# autostart = \["noctalia", "kitty"\]/autostart = ["noctalia"]/' "$F"
sed -i "s/action = \"spawn kitty\"/action = \"spawn $TERM_APP\"/" "$F"
grep -nE '^autostart|Mod\+Return' "$F"
