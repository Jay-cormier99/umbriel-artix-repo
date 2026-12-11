#!/bin/sh
set -e
sudo pacman -S --needed base-devel git meson ninja \
  jemalloc libical nlohmann-json sdbus-cpp tomlplusplus \
  wayland-protocols wlroots0.20 xorg-xwayland stb
