#!/bin/sh
# OPTIONAL. Replaces SDDM with greetd + noctalia-greeter as the login screen.
# Run from a text console (Ctrl+Alt+F2) with the graphical session logged out:
# stopping SDDM ends it. Plasma stays selectable in the greeter.
set -e
cd "$(dirname "$0")"
OUT="$HOME/pkgs"; mkdir -p "$OUT"
printf 'Replace SDDM with greetd as the login screen? [y/N] '; read -r a
[ "$a" = y ] || { echo aborted; exit 1; }

sudo pacman -S --needed greetd
( cd noctalia-greeter && PKGDEST="$OUT" makepkg -sf --noconfirm > "$HOME/build-noctalia-greeter.log" 2>&1 ) \
  || { echo "FAILED: noctalia-greeter (see ~/build-noctalia-greeter.log)"; tail -20 "$HOME/build-noctalia-greeter.log"; exit 1; }
sudo pacman -U --needed "$(ls -t "$OUT"/noctalia-greeter-r*.pkg.tar.zst | head -1)"

sudo cp -n /etc/greetd/config.toml /etc/greetd/config.toml.orig
sudo sed -i 's/^vt = 1/vt = 7/; s|^command = "agreety --cmd /bin/sh"|command = "/usr/bin/noctalia-greeter-session"|' /etc/greetd/config.toml
grep -vE '^\s*#|^\s*$' /etc/greetd/config.toml

sudo dinitctl stop sddm || true
sudo dinitctl disable sddm || true
sudo pacman -S greetd-dinit      # answer y when asked to remove sddm-dinit
sudo dinitctl enable greetd

cat <<'MSG'
Done. greetd is enabled; reboot to see the Noctalia greeter.
Rollback (from a text console):
  sudo dinitctl disable greetd
  sudo pacman -S sddm-dinit      # answer y to removing greetd-dinit
  sudo dinitctl enable sddm
MSG
