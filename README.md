# MultiLink Server for Arch Linux

Arch Linux package for **MultiLink Server**, the desktop part of the
[MultiLink: Remote Keyboard](https://xuwuwei.github.io/keyboard-help/) phone app
for iOS. It turns your phone into a wireless keyboard and trackpad
for your PC.

The official Linux build cannot inject input. This package ships a rebuild that
adds a `uinput` virtual keyboard and trackpad. It works on Wayland compositors
such as Hyprland, Sway and GNOME, and on X11.

> MultiLink Server is proprietary software by iNo Software. This repository does
> not relicense it. It only packages the Linux build for Arch Linux, with the
> developer's permission. See [License](#license).

## Install

### From the AUR

> **Note:** The AUR name is reserved. The upload waits for AUR new-account
> registration to reopen. Until then, build from this repository.

```bash
yay -S multilink-server-bin
```

or

```bash
paru -S multilink-server-bin
```

### From this repository

```bash
git clone https://github.com/sudo-trunks/multilink-server-arch.git
cd multilink-server-arch
makepkg -si
```

`makepkg` downloads the prebuilt binary from the
[releases page](https://github.com/sudo-trunks/multilink-server-arch/releases). The
binary is not stored in the git repository.

Start **MultiLink Server** from your app launcher. The app stays in the system
tray. Open the phone app on the same Wi-Fi network, then pick this PC from the
list.

## Firewall

If `ufw` is on, it blocks the phone by default. Allow the app for your network:

```bash
sudo ufw allow from 192.168.1.0/24 to any app MultiLink
```

Replace `192.168.1.0/24` with your subnet. Find it with `ip -brief addr`.

If `ufw` does not know the app name, allow the two ports directly:

```bash
sudo ufw allow from 192.168.1.0/24 to any port 8333 proto udp
sudo ufw allow from 192.168.1.0/24 to any port 5353 proto udp
```

- `8333/udp` carries keyboard and trackpad data.
- `5353/udp` is mDNS. The phone uses it to find this PC in the list.

## Troubleshooting

**The phone does not list this PC.** The firewall blocks mDNS on port `5353`. Add
the rules above.

**The PC is in the list, but it does not connect.** The firewall blocks port
`8333`. Add the rules above.

**It connects, but keys and clicks do nothing.** Check the virtual device:

```bash
ls -l /dev/uinput
```

After the first install, log out and log in again. The udev rule gives your user
access to `/dev/uinput` at login. If the device is missing, load the module with
`sudo modprobe uinput`. The package loads it at install, and
`modules-load.d` loads it at boot.

**Two PCs show the same name.** Give each PC its own hostname:

```bash
sudo hostnamectl set-hostname my-pc-2
```

To change only the name the phone shows:

```bash
mkdir -p ~/.config/multilink-server
echo "Office PC" > ~/.config/multilink-server/name
```

**See blocked packets.** Run `sudo journalctl -k | grep 'UFW BLOCK'` and compare
the `SRC` address with your phone.

## Files in the package

| Path | Purpose |
| --- | --- |
| `/usr/lib/multilink-server/MultiLinkServer` | The server binary |
| `/usr/bin/multilink-server` | Launcher, sets the name the phone shows |
| `/usr/share/applications/multilink-server.desktop` | App launcher entry |
| `/usr/share/icons/hicolor/scalable/apps/multilink-server.svg` | Icon |
| `/usr/lib/udev/rules.d/70-multilink-uinput.rules` | Gives the user access to `/dev/uinput` |
| `/usr/lib/modules-load.d/multilink-server.conf` | Loads the `uinput` module at boot |
| `/etc/ufw/applications.d/multilink-server` | ufw profile for ports 8333/udp and 5353/udp |

## Remove

```bash
sudo pacman -Rns multilink-server-bin
```

## Build the package

```bash
makepkg -f          # build the package
makepkg --printsrcinfo > .SRCINFO
```

## License

MultiLink Server is proprietary software:

> Copyright (c) 2026 iNo Software (xumingxun, xmxkkk@163.com)

The official builds are published at
<https://github.com/xuwuwei/keyboard-help/releases>. The developer granted
permission to distribute this Arch Linux rebuild by email in December 2026:

> "If the Arch Linux version you make runs well, you can do whatever you want."

The full notice is in [LICENSE](LICENSE). This repository is not affiliated with
iNo Software. The packaging files here are provided as-is, without warranty.
