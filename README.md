# Sway — Personal Configuration

A personal Sway configuration adapted from my i3 setup. Sway-specific files live here; the i3 configuration is used as a reference and remains untouched.

## Structure

```text
.config/sway/
├── README.md
├── config              Main Sway config
├── autostart.conf      Waybar, Mako, and polkit agent
├── bindings.conf       Keybindings and resize/gaps modes
├── workspaces.conf     Workspace names and movement
├── rules.conf          Window rules (app_id and class)
├── colors.conf         Nord border/title colors
├── kitty/              Kitty config and themes
├── scripts/            Volume, screenshot, workspace, and GPU scripts
├── waybar/             Waybar config and style
└── mako/               Mako notification config
```

## Session paths

The shared source directory is `~/dotfiles/sway/.config/sway/`, linked into the Sway session:

```text
~/.config/sway -> ../dotfiles/sway/.config/sway
```

Sway reads `~/.config/sway/config`. Waybar and Mako are launched with explicit config paths under `~/.config/sway/waybar/` and `~/.config/sway/mako/`; separate `~/.config/waybar` and `~/.config/mako` symlinks are not used.

## Dependencies (Arch Linux)

### Required / used by this configuration

| Package | Used for |
|---|---|
| `sway` | Wayland compositor; provides `swaymsg`, `swaynag`, and `swaybar` |
| `swaybg` | Wallpaper |
| `waybar` | Status bar |
| `mako` | Notifications; includes `makoctl` |
| `grim` | Screenshots |
| `kitty` | Terminal |
| `thunar` | File manager |
| `rofi` | Launcher and power menu; Arch's package provides `rofi-wayland` |
| `libnotify` | `notify-send` and notification support |
| `jq` | Used by `scripts/move-window-ws.sh`; also supports the optional Mako menu |
| `brightnessctl` | Brightness keybindings |
| `playerctl` | Media keybindings; also pulled in by Waybar |
| `libpulse` | Provides `pactl` for volume scripts |
| `pipewire-pulse` | PipeWire's PulseAudio-compatible server; use this or `pulseaudio`, not both |
| `mate-polkit` | Authentication agent started by `autostart.conf` |
| `pamixer` | Mute controls for Waybar audio modules |
| `btop` | CPU/memory details on click |
| `pavucontrol` | Audio controls on click |
| `networkmanager` | Backend for Waybar's network module |
| `nm-connection-editor` | Network settings on click |
| `noto-fonts` | Sway and Waybar fonts |
| `ttf-jetbrains-mono-nerd` | Kitty font |

Install the required packages and common extras:

```sh
sudo pacman -Syu \
  sway swaybg waybar mako grim kitty thunar rofi libnotify jq \
  brightnessctl playerctl libpulse pipewire-pulse mate-polkit pamixer \
  btop pavucontrol networkmanager nm-connection-editor noto-fonts \
  ttf-jetbrains-mono-nerd
```

If `pulseaudio` or `pipewire-pulse` is already active, do not install the other.

### Optional

| Package | Enables |
|---|---|
| `xorg-xwayland` | X11 apps under Xwayland, such as Flameshot or X11-only Thunar/lxtask |
| `slurp` | Interactive screenshot area selection |
| `wl-clipboard` | `wl-copy` / `wl-paste` and screenshot-to-clipboard |
| `xdg-desktop-portal` | Portal base; usually installed as a dependency |
| `xdg-desktop-portal-wlr` | Screen sharing and the wlroots portal backend |
| `xdg-desktop-portal-gtk` | File picker and GTK portal backend |
| `lxtask` | `Ctrl+Alt+Delete` task manager; its X11 version needs Xwayland |
| `dex` | Optional XDG autostart block in `autostart.conf` |
| `swayidle` | Idle management |
| `swaylock` | Screen locking |

Optional package install:

```sh
sudo pacman -S slurp wl-clipboard xdg-desktop-portal-wlr \
  xdg-desktop-portal-gtk xorg-xwayland lxtask
```

## Validate and reload

Check the configuration and reload the running session with:

```sh
sway --unsupported-gpu -C -c ~/.config/sway/config
swaymsg reload
makoctl reload
```

`Super+Shift+r` reloads Sway and restarts Waybar.

This machine uses proprietary NVIDIA drivers, so startup uses `--unsupported-gpu`; Sway may still warn, and operation is best-effort. Kernel modesetting (`nvidia-drm.modeset=1`) is enabled. `swaynag_command -` suppresses Swaynag notifications. For a quiet startup, the session entry must launch `sway --unsupported-gpu`; setting it only in `.profile` is not sufficient.

`.profile` remains shared and unchanged. Sway does not read `.xprofile`. X11-only i3 components were not ported: `picom`, `polybar`, `dunst`, `feh`, `i3-msg`, and the i3 theme switcher.

## Keybindings

`$mod` is **Super** (`Mod4`); `$alt` is **Alt** (`Mod1`).

### Basics

| Binding | Action |
|---|---|
| `Super+Return` | Open Kitty |
| `Super+e` | Open Thunar |
| `Super+q` | Kill the focused window |
| `Super+Shift+q` | Exit Sway (works even when an app grabs the keyboard) |
| `Super+d` | Open Rofi launcher |
| `Super+Shift+e` | Open Rofi power menu |
| `Super+Shift+c` | Reload Sway config |
| `Super+Shift+r` | Reload Sway and restart Waybar |
| `Ctrl+Alt+Delete` | Open `lxtask` (X11 task manager) |

### Focus and move windows

| Binding | Action |
|---|---|
| `Super+Left/Down/Up/Right` | Focus left/down/up/right |
| `Super+Shift+Left/Down/Up/Right` | Move the window left/down/up/right |
| `Super+a` | Focus the parent container |
| `Super+space` | Toggle floating |
| `Super+Shift+space` | Toggle focus between tiled and floating windows |
| `Super+Shift+minus` | Move the window to the scratchpad |
| `Super+minus` | Show the scratchpad |
| `Super+left mouse` | Drag a floating window |
| `Super+right mouse` | Resize a floating window |

### Layout

| Binding | Action |
|---|---|
| `Super+b` | Split horizontally |
| `Super+v` | Split vertically |
| `Super+f` | Toggle fullscreen |
| `Super+Control+1` | Stacking layout |
| `Super+Control+2` | Tabbed layout |
| `Super+Control+3` | Toggle split layout |
| `Super+r` | Enter resize mode |
| `Super+r`, then an arrow key | Resize the focused window |
| `Super+r`, then `Return` / `Escape` | Leave resize mode |

### Workspaces

Workspaces `1`–`10` are named `1:一`, `2:二`, `3:三`, `4:四`, `5:五`, `6:六`, `7:七`, `8:八`, `9:九`, and `10:十`.

| Binding | Action |
|---|---|
| `Super+1…9` / `Super+0` | Switch to workspace `1`…`10` |
| `Super+Shift+1…9` / `Super+Shift+0` | Move the window to workspace `1`…`10`, then follow it |
| `Super+Ctrl+Left/Right` | Previous / next workspace |
| `Super+Alt+Left/Right` | Move the focused window to the previous / next workspace in the circular `1`–`10` sequence, then follow it |

### Gaps mode

`Super+Shift+g` enters gaps mode. Press `o` for outer gaps or `i` for inner gaps; `Return` or `Escape` exits the mode.

| Keys after selecting `o` or `i` | Action |
|---|---|
| `+` / `-` / `0` | Increase / decrease by 5 / reset gaps on the current workspace |
| `Shift+plus` / `Shift+minus` / `Shift+0` | Increase / decrease by 5 / reset gaps on all workspaces |

### Multimedia and screenshots

| Binding | Action |
|---|---|
| `XF86AudioRaiseVolume` | Volume up and notify |
| `XF86AudioLowerVolume` | Volume down and notify |
| `XF86AudioMute` | Toggle mute and notify |
| `XF86AudioPlay` | Play / pause |
| `XF86AudioNext` / `XF86AudioPrev` | Next / previous track |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | Adjust brightness by 5% |
| `Print` | Select an area with `slurp`; save a timestamped PNG in `~/Pictures/Screenshots/` and notify |
| `Super+Print` | Save a timestamped fullscreen PNG in `~/Pictures/Screenshots/` and notify |

### Mako commands

```sh
makoctl list
makoctl history
makoctl dismiss
makoctl dismiss -a
makoctl restore
makoctl invoke
makoctl reload
makoctl mode
```

Send a test notification:

```sh
notify-send -a test "Sway" "Mako is working"
```

### Optional Grim commands

```sh
grim shot.png                         # Full screen
grim -o DP-3 shot.png                 # One output
grim -g "0,0 800x600" shot.png        # Area
grim -c shot.png                      # Include cursor
grim -g "$(slurp)" shot.png           # Interactive area; requires slurp
grim - | wl-copy -t image/png         # Clipboard; requires wl-clipboard
```

## Waybar and Mako

- Waybar files: `waybar/config` and `waybar/style.css`; session paths are under `~/.config/sway/waybar/` and are set in `autostart.conf`.
- The Waybar theme is based on `/home/suckseed/git/waybar-themes/config/V2.1c/`. Its `config.jsonc` and `style.css` are adapted for Sway: Omarchy/Hyprland modules are removed and the broken Omarchy CSS import is replaced with local colors.
- Waybar uses the Nord palette, `height=40`, `spacing=6`, and 15px fonts; the active workspace is highlighted.
- **Volume:** `pulseaudio#output` shows an icon and volume percentage; the tooltip shows the percentage.
- **Mic:** `pulseaudio#input`. Left-click opens pavucontrol's Input Devices (`pavucontrol -t 4`); right-click toggles source-mic mute only; scrolling adjusts mic volume.
- **GPU:** `custom/gpu-usage` runs `scripts/gpu-usage.sh` (`nvidia-smi utilization.gpu`) and displays `GPU X%`.
- **VRAM:** `custom/vram-usage` runs `scripts/vram-usage.sh` (`nvidia-smi memory.used,memory.total`) and displays `VRAM X%`.
- Mako config: `mako/config`; the session loads it from `~/.config/sway/mako/`.

## Notes

- Output is pinned to `DP-3` at `2560x1440@165Hz`, scale `1.25`, with `scale_filter linear`. Use scale `1` for the sharpest Xwayland rendering, `1.5` for a larger UI, or `180Hz` if preferred.
- Inner gaps are `6` and outer gaps are `3`; title bars are disabled with `default_border none` and `default_floating_border none`. Output scale is `1.25`.
- `Super+Return` launches Kitty with `~/.config/sway/kitty/kitty.conf`.
- If Rofi fails, replace the `Super+d` / `Super+Shift+e` bindings with a Wayland-native launcher.
- `xorg-xwayland` is not installed in this environment; X11 apps require it.
- `Super+Shift+t` is not bound; the i3 theme switcher was not ported because it calls `i3-msg` and Polybar.
