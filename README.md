# Sway — Personal Configuration

Personal Sway configuration ported from my personal i3 configuration. All Sway-specific source lives in this directory; i3 remains untouched and is used only as a reference.

## Structure

```text
.config/sway/
├─ README.md
├─ config             Main Sway config
├─ autostart.conf      Waybar, Mako, polkit agent
├─ bindings.conf       Keybindings, resize/gaps modes
├─ workspaces.conf     Workspace names and movement
├─ rules.conf          Window rules; app_id + class
├─ colors.conf         Dracula border/title colors
├─ kitty/              Kitty terminal config + themes
├─ scripts/            Volume, screenshot, workspace-move, GPU scripts
├─ waybar/             Waybar config + style
└─ mako/               Mako notification config
```

Shared source directory:

```text
~/dotfiles/sway/.config/sway/
```

Session symlinks:

```text
~/.config/sway -> ../dotfiles/sway/.config/sway
```

No separate `~/.config/waybar` or `~/.config/mako` symlinks are used; `autostart.conf` points Waybar and Mako at `~/.config/sway/waybar/` and `~/.config/sway/mako/`.

What Sway reads:

```text
~/.config/sway/config
```

## Dependencies (Arch Linux)

### Required / used by this config

| Package | Used for |
|---|---|
| `sway` | Wayland compositor; also provides `swaymsg`, `swaynag`, `swaybar` |
| `swaybg` | Wallpaper |
| `waybar` | Status bar |
| `mako` | Notifications; `makoctl` included |
| `grim` | Screenshots |
| `kitty` | Terminal |
| `thunar` | File manager |
| `rofi` | Launcher + powermenu; Arch `rofi` provides `rofi-wayland` |
| `libnotify` | `notify-send`, notification testing, screenshot/volume notifications |
| `jq` | `scripts/move-window-ws.sh`; `makoctl menu` optional |
| `brightnessctl` | Brightness keybindings |
| `playerctl` | Media keybindings; also pulled in by `waybar` |
| `libpulse` | `pactl`, volume scripts |
| `pipewire-pulse` | PipeWire PulseAudio-compatible server; **or** `pulseaudio`, not both |
| `mate-polkit` | Polkit agent started in `autostart.conf` |
| `pamixer` | Mute on right-click for Waybar input/output modules |
| `btop` | CPU / memory on-click |
| `pavucontrol` | Audio on-click |
| `networkmanager` | Network backend for Waybar `network` module |
| `nm-connection-editor` | Network on-click |
| `noto-fonts` | Sway bar / Waybar fonts |
| `ttf-jetbrains-mono-nerd` | Kitty font in `kitty/kitty.conf` |

Install required + common extras:

```sh
sudo pacman -Syu sway swaybg waybar mako grim kitty thunar rofi libnotify jq brightnessctl playerctl libpulse pipewire-pulse mate-polkit pamixer btop pavucontrol networkmanager nm-connection-editor noto-fonts ttf-jetbrains-mono-nerd
```

If `pulseaudio` or `pipewire-pulse` is already active, do not install the other.

### Optional

| Package | Enables |
|---|---|
| `xorg-xwayland` | X11 apps under Xwayland; e.g. X11-only Thunar/lxtask, Flameshot, etc. |
| `slurp` | Interactive screenshot area selection |
| `wl-clipboard` | `wl-copy` / `wl-paste`, screenshot-to-clipboard |
| `xdg-desktop-portal` | Portal base; usually pulled in |
| `xdg-desktop-portal-wlr` | Screensharing / portal backend for wlroots |
| `xdg-desktop-portal-gtk` | File picker + GTK portal backend |
| `lxtask` | Bound to `Ctrl+Alt+Delete`; X11 version needs Xwayland |
| `dex` | Optional XDG autostart block in `autostart.conf` |
| `swayidle` | Idle management |
| `swaylock` | Screen locking |
| `otf-font-awesome` | Icons in Waybar's default configuration; **not needed** - using Unicode icons from Nerd Font instead |

Optional install:

```sh
sudo pacman -S slurp wl-clipboard xdg-desktop-portal-wlr xdg-desktop-portal-gtk xorg-xwayland lxtask
```

## Validate / reload

```sh
sway --unsupported-gpu -C -c ~/.config/sway/config
swaymsg reload
makoctl reload

# Sway keybinding: Super+Shift+r = reload Sway + restart Waybar
```

`--unsupported-gpu` is used on this NVIDIA machine. Sway logs that proprietary NVIDIA drivers are unsupported, but it can run with `--unsupported-gpu`. Kernel modeset (`nvidia-drm.modeset=1`) is enabled. Upstream Sway does not support proprietary NVIDIA, so this is best-effort. `swaynag_command -` suppresses Swaynag notifications; a truly quiet startup needs session `Exec=sway --unsupported-gpu`, not only `.profile`.

`.profile` stays shared and unchanged. Sway does not read `.xprofile`. X11-only i3 pieces were not ported: `picom`, `polybar`, `dunst`, `feh`, `i3-msg`, i3 theme-switcher.

## Keybindings

`$mod` = **Super** (`Mod4`), `$alt` = **Alt** (`Mod1`).

### Basics

| Binding | Action |
|---|---|
| `Super+Return` | Kitty terminal |
| `Super+e` | Thunar |
| `Super+q` | Kill focused window |
| `Super+Shift+q` | Kill focused window (alternative) |
| `Super+Shift+x` | Exit Sway |
| `Super+d` | Rofi launcher |
| `Super+Shift+e` | Rofi powermenu |
| `Super+Shift+c` | Reload Sway config |
| `Super+Shift+r` | Reload Sway + restart Waybar |
| `Ctrl+Alt+Delete` | `lxtask` (X11 task manager) |
| `Super+Shift+t` | Not bound; i3 theme-switcher was not ported |

### Focus & move windows

| Binding | Action |
|---|---|
| `Super+Left/Down/Up/Right` | Focus left/down/up/right |
| `Super+Shift+Left/Down/Up/Right` | Move window left/down/up/right |
| `Super+a` | Focus parent container |
| `Super+space` | Toggle floating |
| `Super+Shift+space` | Toggle focus between tiled + floating |
| `Super+Shift+minus` | Move window to scratchpad |
| `Super+minus` | Show scratchpad |
| `Super+left mouse` | Drag floating window |
| `Super+right mouse` | Resize floating window |

### Layout

| Binding | Action |
|---|---|
| `Super+b` | Split horizontal |
| `Super+v` | Split vertical |
| `Super+f` | Toggle fullscreen |
| `Super+Control+1` | Stacking layout |
| `Super+Control+2` | Tabbed layout |
| `Super+Control+3` | Toggle split layout |
| `Super+r` | Enter resize mode |
| `Super+r`, then `Left/Down/Up/Right` | Resize |
| `Super+r`, then `Return` / `Escape` | Leave resize mode |

### Workspaces

Workspaces `1`–`10` are named `1:一`, `2:二`, `3:三`, `4:四`, `5:五`, `6:六`, `7:七`, `8:八`, `9:九`, `10:十`.

| Binding | Action |
|---|---|
| `Super+1…9`, `Super+0` | Switch to workspace `1`…`10` |
| `Super+Shift+1…9`, `Super+Shift+0` | Move window to workspace `1`…`10`, then follow |
| `Super+Ctrl+Left/Right` | Previous / next workspace |
| `Super+Alt+Left` | Move focused window to previous workspace in circular `1`…`10`, then follow |
| `Super+Alt+Right` | Move focused window to next workspace in circular `1`…`10`, then follow |

### Gaps mode

| Binding | Action |
|---|---|
| `Super+Shift+g` | Enter gaps mode; `Return` / `Escape` exits |
| `Super+Shift+g`, `o`, then `+` / `-` / `0` | Outer gaps current workspace + / - / reset |
| `Super+Shift+g`, `o`, then `Shift++` / `Shift+-` / `Shift+0` | Outer gaps all workspaces + / - / reset |
| `Super+Shift+g`, `i`, then `+` / `-` / `0` | Inner gaps current workspace + / - / reset |
| `Super+Shift+g`, `i`, then `Shift++` / `Shift+-` / `Shift+0` | Inner gaps all workspaces + / - / reset |

### Multimedia & screenshot

| Binding | Action |
|---|---|
| `XF86AudioRaiseVolume` | Volume up + notification |
| `XF86AudioLowerVolume` | Volume down + notification |
| `XF86AudioMute` | Toggle mute + notification |
| `XF86AudioPlay` | Play / pause |
| `XF86AudioNext` | Next track |
| `XF86AudioPrev` | Previous track |
| `XF86MonBrightnessUp` | Brightness +5% |
| `XF86MonBrightnessDown` | Brightness -5% |
| `Print` | Fullscreen screenshot with `grim`; saves timestamped PNG in `~/Pictures/Screenshots/`, then notification |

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

Test notification:

```sh
notify-send -a test "Sway" "Mako berjalan"
```

### Optional Grim commands

```sh
grim shot.png                         # full screen
grim -o DP-3 shot.png                 # one output
grim -g "0,0 800x600" shot.png        # area
grim -c shot.png                      # include cursor
grim -g "$(slurp)" shot.png           # interactive area; needs slurp
grim - | wl-copy -t image/png         # clipboard; needs wl-clipboard
```

## Waybar / Mako config

- Waybar source: `waybar/config`, `waybar/style.css`
- Waybar session config: `~/.config/sway/waybar/` (launched explicitly from `autostart.conf`)
- Waybar theme source: `/home/suckseed/git/waybar-themes/config/V2.1c/`
- V2.1c `config.jsonc` / `style.css` are adapted for Sway; Omarchy + Hyprland modules are removed; broken Omarchy CSS import is replaced by local colors.
- Waybar uses the Nord palette, `height=40`, `spacing=6`, `15px` fonts, and highlights the active/focused workspace.
- **Volume**: `pulseaudio#output` shows `{icon} {volume}%` with Unicode icons (vol-0 to vol-4), tooltip displays volume percentage.
- **Mic**: `pulseaudio#input`. Left-click opens **pavucontrol Input Devices** (`pavucontrol -t 4`); **right-click toggles source mic mute only** (not speaker); scroll adjusts mic volume.
- **GPU**: `custom/gpu-usage` uses `scripts/gpu-usage.sh` (`nvidia-smi utilization.gpu`) and displays `GPU X%`.
- **VRAM**: `custom/vram-usage` uses `scripts/vram-usage.sh` (`nvidia-smi memory.used,memory.total`) and displays `VRAM X%`.
- Mako source: `mako/config`
- Mako session config: `~/.config/sway/mako/` (launched explicitly from `autostart.conf`)
- No `~/.config/waybar` or `~/.config/mako` symlinks are used; Sway sessions use the explicit paths above.

## Notes

- Output is pinned to `DP-3` at native `2560x1440@165Hz`, `scale 1.25`, `scale_filter linear`. Use `scale 1` for sharpest Xwayland, `1.5` for much larger UI, or `180Hz` if preferred.
- Window title bars are disabled via `default_border none` and `default_floating_border none`; gaps and smart layout keep Sway defaults. Output scaling remains `1.25`.
- `$mod+Return` uses `~/.config/sway/kitty/kitty.conf`.
- If `rofi` fails, replace `$mod+d` / `$mod+Shift+e` with a Wayland-native launcher.
- `xorg-xwayland` is not installed in this environment; X11 apps need it.
