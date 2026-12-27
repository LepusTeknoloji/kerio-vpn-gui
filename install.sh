#!/bin/sh
# Installs for the current user (no root needed).
set -eu
ID=io.github.lepusteknoloji.KerioVpnGui
BIN="$HOME/.local/bin/kerio-vpn"
APPS="$HOME/.local/share/applications"

if ! /usr/bin/python3 -c 'import gi; gi.require_version("Gtk", "3.0"); from gi.repository import Gtk' 2>/dev/null; then
    echo "Missing GTK 3 for Python. Run: sudo apt install python3-gi gir1.2-gtk-3.0" >&2
    exit 1
fi
for c in pkexec openssl ip systemctl; do
    command -v "$c" >/dev/null || { echo "Missing command: $c" >&2; exit 1; }
done
[ -x /usr/sbin/kvpncsvc ] || echo "Warning: Kerio Control VPN Client is not installed; install it first." >&2

mkdir -p "$HOME/.local/bin" "$APPS"
install -m 755 "$(dirname "$0")/kerio-vpn" "$BIN"
cat > "$APPS/$ID.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Kerio VPN
Comment=Connect to or disconnect from Kerio VPN
Comment[tr]=Kerio VPN bağlan / kes
Exec="$BIN"
Icon=network-vpn
Terminal=false
Categories=Network;
EOF
echo "Installed. Open \"Kerio VPN\" from the application menu."
