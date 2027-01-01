# arch-hyprland-lua

![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)
![Lua](https://img.shields.io/badge/Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white)
![Waybar](https://img.shields.io/badge/Waybar-1E1E2E?style=for-the-badge&logo=wayland&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

A complete, lightweight, and keyboard-driven **Hyprland** desktop environment configured in **Lua** for **Arch Linux**. Designed for fast deployment from a minimal Arch install with a single automated script, Vim-style navigation, smooth spring animations, minimal **Waybar**, **Rofi (Spotlight Dark)**, **PipeWire** audio, **Bibata** cursor, and full **GTK/Qt** dark mode.

---

## Table of Contents

- [Repository Structure](#repository-structure)
- [Prerequisites](#prerequisites)
- [Step-by-Step Installation Guide](#step-by-step-installation-guide)
- [Post-Installation Setup (Do These In Order)](#post-installation-setup-do-these-in-order)
- [What Gets Installed](#what-gets-installed)
- [Keybindings Reference](#keybindings-reference)
- [Customization](#customization)
- [Troubleshooting](#troubleshooting)
- [License](#license)
- [Author](#author)

---

## Repository Structure

```text
arch-hyprland-lua/
├── hyprland.lua          # Main Hyprland Lua configuration (~/.config/hypr/hyprland.lua)
├── install.sh            # All-in-one Arch Linux dependency & symlink installer
├── waybar/
│   ├── config.jsonc      # Minimal Waybar layout (workspaces, submap, window, battery, clock)
│   └── style.css         # Waybar styling (JetBrainsMono Nerd Font Propo, black bar)
├── README.md             # Documentation & setup guide
└── LICENSE               # MIT License
```

---

## Prerequisites

Before starting, make sure you have:

1. A working **Arch Linux** installation (barebones TTY or existing desktop environment).
2. A regular user account with `sudo` privileges (**do not** run `install.sh` as `root`).
3. An active internet connection.

---

## Step-by-Step Installation Guide

Follow these steps in exact order to go from a fresh Arch Linux install to a fully working Hyprland desktop.

### Step 1: Connect to the Internet (Skip if Already Connected)

If you are on a bare Arch Linux TTY using `NetworkManager`:

```bash
nmcli device wifi connect "YOUR_WIFI_NAME" password "YOUR_WIFI_PASSWORD"
```

Verify connectivity:

```bash
ping -c 3 archlinux.org
```

---

### Step 2: Install Git & Clone This Repository

```bash
sudo pacman -S --needed git
git clone [https://github.com/KIRAN-KUMAR-K3/arch-hyprland-lua.git](https://github.com/KIRAN-KUMAR-K3/arch-hyprland-lua.git)
cd arch-hyprland-lua
```

---

### Step 3: Run the Automated Installer (`install.sh`)

Make the script executable and run it:

```bash
chmod +x install.sh
./install.sh
```

**What `install.sh` executes automatically, in order:**
1. **System Clock & Update:** Enables NTP synchronization (`timedatectl set-ntp true`) and runs a full system upgrade (`pacman -Syu`).
2. **AUR Helper:** Installs `git`, `base-devel`, and compiles `yay` if it is not already installed.
3. **Core Packages:** Installs Hyprland, portals, Waybar, Rofi, Mako, Kitty, PipeWire audio stack, Qt/GTK Wayland & dark mode tools, Noto & JetBrainsMono Nerd fonts, Chromium, Nemo, `imv`, `mpv`, Bluetooth (`bluez`), and media utilities.
4. **System Services:** Rebuilds the font cache (`fc-cache -fv`) and enables `bluetooth.service`.
5. **AUR Packages:** Installs `bibata-cursor-theme` and prompts you if you want to install `spotify`.
6. **Display Manager (Optional):** Prompts you to install and enable `ly` (lightweight TUI display manager on `tty2`) while disabling `gdm` if present.
7. **Rofi Theme:** Generates `~/.config/rofi/config.rasi`, clones `rofi-themes-collection`, installs `spotlight-dark`, and applies it automatically.
8. **Backup & Symlinks:** Backs up any existing configs with a timestamp (`.bak.YYYYMMDD_HHMMSS`) and symlinks:
   - `hyprland.lua` → `~/.config/hypr/hyprland.lua`
   - `waybar/config.jsonc` → `~/.config/waybar/config.jsonc`
   - `waybar/style.css` → `~/.config/waybar/style.css`

---

### Step 4: Reboot & Launch Hyprland

```bash
sudo reboot
```

- **If you enabled `ly` (or use `gdm`):** Select **Hyprland** from the session switcher and log in.
- **If you are not using a display manager:** Log into TTY and run `start-hyprland` (or `Hyprland`).

---

## Post-Installation Setup (Do These In Order)

Once inside Hyprland, complete these 4 quick steps to finalize theming and hardware settings.

### 1. Enable GTK Dark Mode
1. Press `SUPER + Space` to open Rofi.
2. Search for and open **`nwg-look`** (GTK Settings).
3. Under **Widget**, select **`Adwaita-dark`**.
4. Set **Color Scheme** to **`Prefer Dark`**.
5. Click **Apply** and close.

### 2. Enable Qt Dark Mode
1. Press `SUPER + Space` and open **`qt6ct`**.
2. Set a dark **Color Scheme** (e.g., `darker`).
3. Click **Apply** and **OK**.
*(Note: `QT_QPA_PLATFORMTHEME=qt6ct` is already configured in `hyprland.lua`.)*

### 3. Configure Your Monitor Resolution & Scaling
By default, `hyprland.lua` auto-detects monitors. To set a custom resolution, refresh rate, or scale:

1. Press `SUPER + T` to open a terminal and list your connected displays:
   ```bash
   hyprctl monitors all
   ```
2. Note your monitor name (e.g., `eDP-1` or `DP-1`), then edit `hyprland.lua`:
   ```lua
   hl.monitor({
       output   = "DP-1",
       mode     = "1920x1080@60",
       position = "auto",
       scale    = "1",
   })
   ```

### 4. Verify Audio & Bluetooth
- **Audio:** Press `SUPER + Space` → open **`pavucontrol`** to verify your PipeWire output/input devices.
- **Bluetooth:** Check status in terminal with `systemctl status bluetooth` and pair devices using `bluetoothctl`.

---

## What Gets Installed

| Category | Packages |
| :--- | :--- |
| **Window Manager & Core** | `hyprland`, `xdg-desktop-portal-hyprland`, `hyprpolkitagent`, `waybar`, `rofi`, `mako`, `kitty` |
| **Audio (PipeWire)** | `pipewire`, `wireplumber`, `pipewire-audio`, `pipewire-pulse`, `pipewire-alsa`, `pipewire-jack`, `pavucontrol` |
| **Theming & Dark Mode** | `nwg-look`, `gnome-themes-extra`, `qt5-wayland`, `qt6-wayland`, `qt6ct`, `bibata-cursor-theme` (AUR) |
| **Fonts** | `noto-fonts`, `noto-fonts-cjk`, `noto-fonts-emoji`, `ttf-jetbrains-mono-nerd` |
| **Applications** | `chromium`, `nemo`, `imv`, `mpv`, `spotify` (AUR, optional) |
| **Hardware & Utilities** | `brightnessctl`, `playerctl`, `bluez`, `bluez-utils`, `bluez-deprecated-tools`, `reflector`, `man-db`, `man-pages`, `ly` (optional) |

---

## Keybindings Reference

**Modifiers:** `SUPER` (Windows/Command key) | `SUPER + SHIFT` (Secondary modifier)

### Applications

| Keybind | Action |
| :--- | :--- |
| `SUPER + T` | Open Terminal (auto-detects `kitty`, `alacritty`, `foot`, `wezterm`, etc.) |
| `SUPER + E` | Open File Manager (`nemo`) |
| `SUPER + B` | Open Browser (`chromium`) |
| `SUPER + M` | Open Music (`spotify`) |
| `SUPER + N` | Open Notion (Chromium Web App) |
| `SUPER + Space` | Application Launcher (`rofi -show drun -show-icons`) |
| `SUPER + SHIFT + Space` | Command Runner (`rofi -show run`) |

### Window Management

| Keybind | Action |
| :--- | :--- |
| `SUPER + Q` | Close active window |
| `SUPER + SHIFT + Q` | Exit Hyprland |
| `SUPER + SHIFT + T` | Toggle floating mode |
| `SUPER + SHIFT + F` | Toggle maximized fullscreen |
| `SUPER + P` | Toggle pseudo-tiling |
| `SUPER + h / j / k / l` | Move focus Left / Down / Up / Right (Vim-style) |
| `SUPER + SHIFT + h / j / k / l` | Move window Left / Down / Up / Right |
| `SUPER + Left Click Drag` | Move window with mouse |
| `SUPER + Right Click Drag` | Resize window with mouse |

### Workspaces & Scratchpad

| Keybind | Action |
| :--- | :--- |
| `SUPER + [1–9, 0]` | Switch to workspace `1–10` |
| `SUPER + SHIFT + [1–9, 0]` | Move active window to workspace `1–10` |
| `SUPER + S` | Toggle scratchpad (`special:magic`) |
| `SUPER + SHIFT + S` | Send active window to scratchpad |
| `SUPER + Mouse Scroll` | Cycle through existing workspaces |
| `3-Finger Horizontal Swipe` | Switch workspaces on touchpad |

### Media & Hardware Keys

| Key | Action |
| :--- | :--- |
| `XF86AudioRaiseVolume` / `LowerVolume` | Volume up / down (`±5%` via `wpctl`) |
| `XF86AudioMute` / `MicMute` | Mute / unmute audio & microphone |
| `XF86MonBrightnessUp` / `Down` | Screen brightness up / down (`±5%` via `brightnessctl`) |
| `XF86AudioPlay` / `Pause` / `Next` / `Prev` | Media playback control (`playerctl`) |

---

## Customization

- **Swap Default Programs:** Edit the `MY PROGRAMS` section at the top of `hyprland.lua` to change your browser, file manager, or terminal.
- **Change Rofi Theme:** Press `SUPER + SHIFT + Space`, run `rofi-theme-selector`, preview themes with `Enter`, and press `Alt + A` to apply.
- **Reload Waybar After Edits:**
  ```bash
  killall waybar && waybar &
  ```
- **Modularize Your Lua Config:** Split sections (e.g., `colors.lua`, `keybinds.lua`) into separate files inside `~/.config/hypr/` and load them in `hyprland.lua` with `require("filename")`.

---

## Troubleshooting

- **Cursor theme didn't update immediately:** Log out (`SUPER + SHIFT + Q`) and log back into Hyprland so `XCURSOR_SIZE`, `HYPRCURSOR_SIZE`, and `hyprctl setcursor Bibata-Modern-Ice 30` take full effect.
- **No audio after install:** Reboot once after PipeWire installation so user systemd services (`pipewire`, `pipewire-pulse`, `wireplumber`) start cleanly.
- **Waybar styles not applying:** Ensure the file is named `style.css` (singular) inside `~/.config/waybar/` and restart Waybar.
- **Need to revert to your old config:** Check `~/.config/hypr/` and `~/.config/waybar/` for `.bak.<timestamp>` backup files created by `install.sh`.

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## Author

**Kiran Kumar K** — [@KIRAN-KUMAR-K3](https://github.com/KIRAN-KUMAR-K3)
