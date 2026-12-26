#!/bin/sh
# Puts Harbor on a Raspberry Pi. Run it with:  sudo sh install.sh
# It downloads one package, checks it's the right one, and installs it. Your files and apps stay as they are.
# To remove Harbor later:  sudo apt remove harbor-desktop
set -e
URL="${HARBOR_URL:-https://raw.githubusercontent.com/HiPSTech/harbor-releases/main}"
FILE="harbor-desktop_1.8_arm64.deb"; SUM="465c11529db4e71badda5097dfab61ac867d4eea69a158c5fe6d6c7c1af04df3"
CHAT="rastion_1.1.0_arm64.deb"; CHATSUM="e74667f47047c0987bc5ca942510b28d682136c76845eb2e7cffc69f5fa57b09"
say() { printf '%s\n' "$*"; }
stop() { say "$*" >&2; exit 1; }
[ "$(id -u)" = 0 ] || stop "Please put sudo in front, so Harbor can be installed: sudo sh install.sh"
[ "$(dpkg --print-architecture)" = arm64 ] || stop "Harbor needs the 64-bit Raspberry Pi OS. This Pi runs a different one, so nothing was changed."
. /etc/os-release
[ "$VERSION_CODENAME" = trixie ] || stop "Harbor is made for Raspberry Pi OS 13 (trixie). This is $PRETTY_NAME, so nothing was changed."
command -v labwc-pi >/dev/null || [ -e /usr/bin/labwc-pi.distrib ] || stop "Harbor needs Raspberry Pi OS with its desktop. Nothing was changed."
FREE=$(df -Pm / | awk 'NR==2 {print $4}'); [ "$FREE" -gt 600 ] || stop "There are only $FREE MB free. Harbor needs about 600 MB to install. Nothing was changed."
D=$(mktemp -d); trap 'rm -rf "$D"' EXIT; chmod 755 "$D"
fetch() {
  if command -v curl >/dev/null; then curl -fsSL -o "$D/$1" "$URL/pool/$1"
  elif command -v wget >/dev/null; then wget -q -O "$D/$1" "$URL/pool/$1"
  else python3 -c 'import sys, urllib.request; urllib.request.urlretrieve(*sys.argv[1:])' "$URL/pool/$1" "$D/$1" 2>/dev/null; fi
}
# Rastion, the chat app, comes along, unless this person already has their own copy
chat() {
  [ -n "$CHAT" ] || return 0
  HOMEDIR=$(getent passwd "${SUDO_USER:-root}" | cut -d: -f6); [ ! -e "$HOMEDIR/.local/bin/rastion" ] || { say "Rastion is already here, so it stays as it is."; return 0; }
  fetch "$CHAT" && echo "$CHATSUM  $D/$CHAT" | sha256sum -c --quiet - >/dev/null 2>&1 && DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=300 -y -q install "$D/$CHAT" >"$D/log" 2>&1 && say "Rastion is installed too." || say "Rastion couldn't be added this time. Harbor itself is fine."
}
say "1 of 3  Downloading Harbor 1.8..."
fetch "$FILE" || stop "The download didn't work. Check the internet and try again."
echo "$SUM  $D/$FILE" | sha256sum -c --quiet - >/dev/null 2>&1 || stop "The download doesn't match what it should be, so it was thrown away. Try again."
say "2 of 3  Getting the list of parts it needs..."
apt-get -q update >/dev/null || stop "The Pi couldn't load its list of software. Check the internet and try again."
say "3 of 3  Installing. This takes a few minutes. Don't unplug the Pi."
DEBIAN_FRONTEND=noninteractive apt-get -o DPkg::Lock::Timeout=300 -y -q install "$D/$FILE" >"$D/log" 2>&1 || { tail -15 "$D/log"; stop "Harbor couldn't be installed."; }
chat
say ""; say "Harbor 1.8 is installed. Restart the Pi to see it:  sudo reboot"
say "From now on your password is needed to log in. New versions show up in System Settings, General, Software Update."
