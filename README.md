# omarchy-session-project

Session management scripts for [Hyprland](https://hyprland.org/) (Omarchy desktop). Save, restore, and manage window layouts across workspaces and monitors.

## Features

- Save and restore window positions, workspaces, and monitor assignments
- Multi-profile Chrome/Chromium support (interactive profile selection)
- Hyprland window group preservation
- Graceful browser close (SIGQUIT) to preserve browser session/tabs
- Special workspace windows are excluded from close/save
- Interactive session list and delete

## Scripts

| Script | Description |
|--------|-------------|
| `omarchy-session-save [name]` | Save current window layout (default: "default") |
| `omarchy-session-restore [name]` | Restore a saved session |
| `omarchy-session-close [--force]` | Close all windows gracefully |
| `omarchy-session-list` | List saved sessions |
| `omarchy-session-delete [name]` | Delete sessions (interactive without args) |

## Install

```bash
git clone https://github.com/gilvaju/omarchy-session-project.git
cd omarchy-session-project
./install.sh
```

## Dependencies

- Hyprland
- Python 3
- `uwsm-app` (for launching apps in Wayland session)
- `hyprctl` (Hyprland CLI)

## Usage

```bash
# Save current layout
omarchy-session-save work

# Close all windows (browsers saved gracefully)
omarchy-session-close

# Restore saved layout
omarchy-session-restore work

# List saved sessions
omarchy-session-list

# Delete a session interactively
omarchy-session-delete
```

### Chrome multi-profile

When saving, if multiple Chrome profiles exist, the script asks which profiles are active:

```
Chrome profiles (3 windows open):
  0: Gilvan (Default)
  1: sismarcenaria.com.br (Profile 1)

Which profiles are in use? (e.g., '0 1' or Enter for all)
> 0 1
```

### Waybar integration

Add to your waybar `config.jsonc`:

```jsonc
"custom/session-restore": {
    "format": "󱂬",
    "on-click": "omarchy-session-restore default",
    "on-click-right": "omarchy-session-list",
    "tooltip-format": "Restore default session"
}
```

## Sessions storage

Sessions are saved as JSON in `~/.config/omarchy/sessions/`.

## Known limitations / future work

- Chrome shows a "Restore" CTA on startup instead of auto-restoring tabs (due to SIGQUIT close). Investigate `--restore-last-session` flag or manipulating Chrome's `exit_type` preference.
- Identify Chrome windows by active tab title to move specific windows into correct groups or workspaces after restore.

## License

MIT
