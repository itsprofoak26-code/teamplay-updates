#!/bin/bash
# Installs EDOPro Team Play in ~/Applications/EDOPro-TeamPlay, or repairs the copy that is there.
# Your settings, decks and replays are kept.
set -e
url="https://github.com/itsprofoak26-code/teamplay-updates/releases/download/v23/EDOPro-TeamPlay-v23-mac.zip"
dir="$HOME/Applications/EDOPro-TeamPlay"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
echo "Downloading EDOPro Team Play..."
curl -fL --progress-bar -o "$tmp/game.zip" "$url"
echo "Unpacking..."
keep=()
if [ -f "$dir/config/system.conf" ]; then keep=(--exclude "EDOPro-TeamPlay/config/system.conf" --exclude "EDOPro-TeamPlay/deck/*"); fi
mkdir -p "$HOME/Applications"
rm -rf "$dir/EDOPro-TeamPlay.app"
# not unzip: the one on Macs fails on names with symbols such as a star
LC_ALL=en_US.UTF-8 tar -xf "$tmp/game.zip" -C "$HOME/Applications" ${keep[@]+"${keep[@]}"}
echo "Done. The game is in $dir"
open "$dir/EDOPro-TeamPlay.app"
