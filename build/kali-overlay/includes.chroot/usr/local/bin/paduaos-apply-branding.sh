#!/bin/bash
# Aplica o wallpaper da PaduaOS na sessao KDE do usuario.
MARK="${XDG_CONFIG_HOME:-$HOME/.config}/paduaos-branding.done"
[ -e "$MARK" ] && exit 0
sleep 3
WALL="/usr/share/paduaos/paduaos-wallpaper.jpg"
if [ -f "$WALL" ] && command -v plasma-apply-wallpaperimage >/dev/null 2>&1; then
  plasma-apply-wallpaperimage "$WALL" >/dev/null 2>&1 || true
fi
if [ -f "$WALL" ] && command -v kwriteconfig6 >/dev/null 2>&1; then
  kwriteconfig6 --file kscreenlockerrc --group Greeter --group Wallpaper --group image --key Image "$WALL" >/dev/null 2>&1 || true
  kwriteconfig6 --file kscreenlockerrc --group Greeter --group Wallpaper --group image --key PreviewImage "$WALL" >/dev/null 2>&1 || true
fi
mkdir -p "$(dirname "$MARK")" && touch "$MARK"
