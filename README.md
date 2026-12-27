# Kerio VPN GUI for Linux

A small GTK window for the **Kerio Control VPN Client** on Linux, which ships without a graphical interface.

*[Türkçe açıklama aşağıda](#türkçe)*

![Main window](docs/connected.png) ![Settings](docs/settings.png)

- Connect and disconnect
- Shows the VPN address and the networks reached through the VPN
- Set the server, user name and password
- Shows why a connection failed, with a log viewer
- English and Turkish, chosen from the system language

> Unofficial project. Not affiliated with or endorsed by GFI Software or Kerio. It does not include the VPN client.

## Requirements

- The official Kerio Control VPN Client `.deb`, already installed
- A systemd-based Debian or Ubuntu desktop with a polkit agent (GNOME has one)
- `sudo apt install python3-gi gir1.2-gtk-3.0 pkexec openssl` (on older releases, `pkexec` is in `policykit-1`)

Developed on Debian 12 (GNOME, Wayland) with client 10.0.1. Other setups are untested; reports are welcome.

## Install

```bash
git clone https://github.com/LepusTeknoloji/kerio-vpn-gui.git
cd kerio-vpn-gui
./install.sh
```

Then open **Kerio VPN** from the application menu.

To uninstall, delete these files; the VPN client and its settings are not affected:

- `~/.local/bin/kerio-vpn`
- `~/.local/share/applications/io.github.lepusteknoloji.KerioVpnGui.desktop`
- `~/.config/kerio-vpn.json`

## How it works

The window controls the client's own `kerio-kvc` service. Connecting, disconnecting and saving settings ask for your password through `pkexec`; the window itself does not run as root.

Saving settings writes `/etc/kerio-kvc.conf` and the package's debconf values, then restarts the service. If the VPN is connected at that moment, the previous file is kept as `/etc/kerio-kvc.conf.yedek`.

## Security notes

- The client's file format stores the password with a simple XOR, not encryption. The file is readable by root only.
- `~/.config/kerio-vpn.json` holds the server, user name and fingerprint, never the password.
- A new or changed server fingerprint must be accepted by you. The client uses MD5 fingerprints; confirm them with your administrator.
- With a wrong password the service retries every 30 seconds, which may lock your account. Press **Disconnect** to stop it.

## Türkçe

Linux'ta arayüzü olmayan **Kerio Control VPN Client** için küçük bir pencere: bağlan / kes, VPN adresi, sunucu – kullanıcı – şifre ayarı, hata nedeni ve günlük. Sistem dili Türkçe ise arayüz Türkçe açılır.

Önce resmî Kerio Control VPN Client `.deb` paketini kurun, sonra:

```bash
sudo apt install python3-gi gir1.2-gtk-3.0 pkexec openssl
git clone https://github.com/LepusTeknoloji/kerio-vpn-gui.git
cd kerio-vpn-gui
./install.sh
```

Uygulama menüsünden **Kerio VPN**'i açın.

Resmî bir proje değildir; GFI Software ya da Kerio ile bağlantısı yoktur.

## License

[MIT](LICENSE)
