#!/bin/sh
set -e
cd "$(dirname "$0")"
OUT="$HOME/pkgs"; mkdir -p "$OUT"
for p in umbriel noctalia-git xdg-desktop-portal-umbriel luciole; do
  echo "== $p"
  ( cd "$p" && PKGDEST="$OUT" makepkg -sf --noconfirm > "$HOME/build-$p.log" 2>&1 ) \
    || { echo "FAILED: $p (see ~/build-$p.log)"; tail -20 "$HOME/build-$p.log"; exit 1; }
done
sudo pacman -U --needed $(for p in umbriel noctalia-git xdg-desktop-portal-umbriel luciole; do ls -t "$OUT"/$p-r*.pkg.tar.zst | head -1; done)
echo ALL-DONE
