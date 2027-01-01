# arch-hyprland-lua

![Arch Linux](https://img.shields.io/badge/Arch%20Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![Hyprland](https://img.shields.io/badge/Hyprland-58E1FF?style=for-the-badge&logo=wayland&logoColor=black)
![Lua](https://img.shields.io/badge/Lua-2C2D72?style=for-the-badge&logo=lua&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge)

A clean, lightweight **Hyprland** configuration written in **Lua** for **Arch Linux**. Built for speed, Vim-style keyboard navigation, smooth spring animations, and minimal visual clutter.

---

## Highlights

- **Lua-based Configuration:** Clean, modular structure located at `~/.config/hypr/hyprland.lua`.
- **Visual Style:** `10px` rounded corners, `3px` cyan-to-green active borders (`#33ccff` → `#00ff99`), subtle drop shadows, `0.85` inactive window opacity, and blur disabled for lower GPU overhead.
- **Smooth Animations:** Custom Bezier curves paired with spring physics for snappy window transitions.
- **Vim-Style Navigation:** Move focus and reposition windows using `h`, `j`, `k`, `l`.
- **Touchpad & Media Ready:** 3-finger horizontal workspace swipe, `wpctl` audio controls, `brightnessctl` backlight controls, and `playerctl` media playback.

---

## Dependencies

Install the core packages on Arch Linux before applying this configuration:

```bash
sudo pacman -S hyprland waybar rofi nemo chromium hyprpolkitagent qt6ct \
  wireplumber brightnessctl playerctl kitty
```

**Optional:**
- `spotify` (AUR) — bound to `SUPER + M`
- `xdg-terminal-exec` or any supported terminal (`kitty`, `alacritty`, `foot`, `wezterm`, `gnome-terminal`, `xterm`) — auto-detected by the terminal launcher

---

## Installation

1. **Back up your existing Hyprland config** (if any):
   ```bash
   mv ~/.config/hypr/hyprland.lua ~/.config/hypr/hyprland.lua.bak 2>/dev/null
   ```

2. **Clone this repository:**
   ```bash
   git clone [https://github.com/KIRAN-KUMAR-K3/arch-hyprland-lua.git](https://github.com/KIRAN-KUMAR-K3/arch-hyprland-lua.git)
   cd arch-hyprland-lua
   ```

3. **Copy or symlink the config:**
   ```bash
   mkdir -p ~/.config/hypr
   ln -sf "$(pwd)/hyprland.lua" ~/.config/hypr/hyprland.lua
   ```

4. **Reload Hyprland** (or log out and log back in) for all environment variables and autostart services (`waybar`, `hyprpolkitagent`) to take effect.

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
| `SUPER + J` | Toggle split orientation (Dwindle) |
| `SUPER + h / l / k` | Focus window Left / Right / Up |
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

## Customization

- **Default Programs:** Edit the `MY PROGRAMS` block near the top of `hyprland.lua` to swap your browser, file manager, or launcher.
- **Monitors:** Adjust `hl.monitor(...)` to set a fixed resolution, refresh rate, or scaling factor.
- **Modular Config:** Split sections (colors, binds, rules) into separate `.lua` files inside `~/.config/hypr/` and load them using `require("filename")`.

---

## License

This project is licensed under the **MIT License** — see the [LICENSE](LICENSE) file for details.

---

## Author

**Kiran Kumar K** — [@KIRAN-KUMAR-K3](https://github.com/KIRAN-KUMAR-K3)
