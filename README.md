# umbriel-artix-repo

Umbriel (compositor) + Noctalia (shell) + Luciole (file manager) on Artix Linux with dinit and elogind, built as pacman packages from pinned upstream commits of github.com/noctalia-dev.

Tested on a stock, fully updated Artix dinit + KDE Plasma install (2026-12-10). Plasma stays installed; SDDM stays the display manager.

## Replay

    sudo pacman -S --needed git
    git clone https://github.com/Jay-cormier99/umbriel-artix-repo ~/umbriel-artix-repo
    cd ~/umbriel-artix-repo
    ./prerequisites.sh
    ./build-all.sh
    ./user-config.sh konsole

Log out of Plasma, choose Umbriel in SDDM, log in.

## Packages

| Package | Upstream commit |
|---|---|
| umbriel | 211c436f2 |
| noctalia-git (provides/conflicts noctalia; galaxy ships 5.6.0) | 3de8094d7 |
| xdg-desktop-portal-umbriel | 605ae52ba |
| luciole | fec4265c3 |

## Notes

- Noctalia starts from umbriel `autostart`, not a dinit service, so it runs inside the elogind login session (polkit agent, lock screen).
- umbriel ships its own dinit user services; the user dinit from `dbus-dinit-user` on the stock install is all it needs. seatd gets installed as a wlroots dependency but is not enabled.
- Leave the session with `umbriel msg session-quit` and Enter. In a VM, Mod+Escape may not reach umbriel.
- noctalia-greeter is not included.
