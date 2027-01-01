# arch-hyprland-lua

![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)
![Lua](https://img.shields.io/badge/Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

A clean, minimal, and keyboard-driven **Hyprland** setup written in **Lua** for **Arch Linux**. Includes an automated installation script, minimal **Waybar** status bar, **Rofi** launcher with Spotlight Dark theme, **Bibata** cursor, full **PipeWire** audio, and **GTK/Qt** dark mode support.

---

## Repository Structure

```text
arch-hyprland-lua/
├── hyprland.lua       # Main Hyprland Lua configuration
├── install.sh         # Automated Arch Linux setup & symlink script
├── waybar/
│   ├── config.jsonc   # Minimal Waybar modules (workspaces, window, battery, clock)
│   └── style.css      # Waybar styling (JetBrainsMono Nerd Font Propo)
├── README.md
└── LICENSE
```

---

## Features

- **Lua-Based Hyprland Config:** Clean configuration at `~/.config/hypr/hyprland.lua` with `10px` rounded corners, `3px` cyan-to-green active borders (`#33ccff` → `#00ff99`), `0.85` inactive opacity, and smooth Bezier/spring animations.
- **One-Command Automated Setup:** `install.sh` handles NTP clock sync, `yay` installation, official & AUR packages, Bluetooth, font caching, Rofi theming, and config symlinking (with automatic timestamped backups).
- **Minimal Waybar:** Top status bar showing Hyprland workspaces, submap, active window title, battery level, and clock.
- **Rofi App Launcher:** Pre-configured with the `spotlight-dark` theme for both desktop apps (`drun`) and command execution (`run`).
- **Vim-Style Navigation:** Focus and move windows using `h`, `j`, `k`, `l` with fast key repeat (`repeat_rate = 25`, `repeat_delay = 300`).
- **Complete Desktop Stack:** PipeWire + WirePlumber + `pavucontrol`, `mako` notifications, `hyprpolkitagent`, `Bibata-Modern-Ice` cursor, and `nwg-look` + `qt6ct` for consistent dark mode.

---

## Quick Install

> **Note:** Run this on a fresh or existing Arch Linux installation as a regular user (not `root`).

```bash
git clone [https://github.com/KIRAN-KUMAR-K3/arch-hyprland-lua.git](https://github.com/KIRAN-KUMAR-K3/arch-hyprland-lua.git)
cd arch-hyprland-lua
chmod +x install.sh
./install.sh
```

### What `install.sh` Installs
- **Core & WM:** `hyprland`, `xdg-desktop-portal-hyprland`, `hyprpolkitagent`, `waybar`, `rofi`, `mako`, `kitty`
- **Audio:** `pipewire`, `wireplumber`, `pipewire-audio`, `pipewire-pulse`, `pipewire-alsa`, `pipewire-jack`, `pavucontrol`
- **Theming & Fonts:** `nwg-look`, `gnome-themes-extra`, `qt5-wayland`, `qt6-wayland`, `qt6ct`, `noto-fonts`, `noto-fonts-cjk`, `noto-fonts-emoji`, `ttf-jetbrains-mono-nerd`, `bibata-cursor-theme` (AUR)
- **Apps & Utilities:** `chromium`, `nemo`, `imv`, `mpv`, `brightnessctl`, `playerctl`, `bluez`, `bluez-utils`, `bluez-deprecated-tools`, `reflector`
- **Optional Prompts:** `spotify` (AUR) and `ly` TUI display manager (`tty2`)

---

## Post-Install Steps (Dark Mode)

After running `install.sh` and logging into Hyprland:

1. **GTK Dark Mode:** Launch `nwg-look` (`SUPER + Space` → `nwg-look`), select **Adwaita-dark**, set color scheme to **Prefer Dark**, and click **Apply**.
2. **Qt Dark Mode:** Launch `qt6ct` (`SUPER + Space` → `qt6ct`) and select a dark color scheme.

---

## Keybindings

Main modifier: `SUPER` | Secondary modifier: `SUPER + SHIFT`

### Applications

| Keybind | Action |
| :--- | :--- |
| `SUPER + T` | Open Terminal (auto-detected) |
| `SUPER + E` | Open File Manager (`nemo`) |
| `SUPER + B` | Open Browser (`chromium`) |
| `SUPER + M` | Open Music (`spotify`) |
| `SUPER + N` | Open Notion (Chromium Web App) |
| `SUPER + Space` | App Launcher (`rofi -show drun`) |
| `SUPER + SHIFT + Space` | Command Runner (`rofi -show run`) |

### Window Management

| Keybind | Action |
| :--- | :--- |
| `SUPER + Q` | Close active window |
| `SUPER + SHIFT + Q` | Exit Hyprland |
| `SUPER + SHIFT + T` | Toggle floating mode |
| `SUPER + SHIFT + F` | Toggle maximized fullscreen |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + h / j / k / l` | Focus window Left / Down / Up / Right |
| `SUPER + SHIFT + h / j / k / l` | Move window Left / Down / Up / Right |
| `SUPER + Left Click Drag` | Move window |
| `SUPER + Right Click Drag` | Resize window |

### Workspaces & Scratchpad

| Keybind | Action |
| :--- | :--- |
| `SUPER + [1–9, 0]` | Switch to workspace `1–10` |
| `SUPER + SHIFT + [1–9, 0]` | Move active window to workspace `1–10` |
| `SUPER + S` | Toggle scratchpad (`magic`) |
| `SUPER + SHIFT + S` | Send active window to scratchpad |
| `SUPER + Mouse Scroll` | Cycle through existing workspaces |
| `3-Finger Swipe (Horizontal)` | Switch workspaces (Touchpad) |

### Media & Hardware Keys

| Key | Action |
| :--- | :--- |
| `XF86AudioRaiseVolume` / `LowerVolume` | Adjust volume (`±5%`) |
| `XF86AudioMute` / `MicMute` | Toggle audio / mic mute |
| `XF86MonBrightnessUp` / `Down` | Adjust screen brightness (`±5%`) |
| `XF86AudioPlay` / `Pause` / `Next` / `Prev` | Media playback control (`playerctl`) |

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## Author

**Kiran Kumar K** — [@KIRAN-KUMAR-K3](https://github.com/KIRAN-KUMAR-K3)
