# Personal WezTerm Config

A personal [WezTerm](https://wezfurlong.org/wezterm/) configuration with custom themes, background images, a [tabline.wez](https://github.com/michaelbrusegard/tabline.wez) status bar, right-click copy/paste, and an optional PowerShell 7 profile.

## Features

- **Custom Themes** ([themes/](themes/)):
  - `tactical-noir` (default) — dark crimson/charcoal palette with `backgrounds/wezterm2.png`
  - `retrocode` — muted forest/sand palette with `backgrounds/wezterm.png`
- **Status & Tab Bar**: Powered by `tabline.wez` with Nerd Font pixelated separators, active/inactive tab `cwd` & `process` indicators, mode-aware colors (`normal`, `copy`, `search`), and `ram` / `cpu` widgets.
- **Mouse Binding**: Right-click copies the current selection to the clipboard, or pastes from the clipboard when nothing is selected.
- **Font & Rendering**: Configured for `JetBrainsMono Nerd Font Propo` (size `11.0`) and `OpenGL` front-end.
- **PowerShell Profile** ([wezterm-profile.ps1](wezterm-profile.ps1)): Optional `pwsh.exe` startup script with UTF-8 encoding, `PSReadLine` inline predictions, `carapace` completions, `starship` prompt, OSC 7 working-directory reporting, and a `Find-Dir` (`fd` + `fzf`) helper.

## Prerequisites

- [WezTerm](https://wezfurlong.org/wezterm/installation.html) (version `20220807-113146-c2fee766` or newer)
- [Git](https://git-scm.com/) (used by WezTerm to fetch `tabline.wez` automatically on first launch)
- [JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads) (`JetBrainsMono Nerd Font Propo` is used for text and tabline icons)

### Optional (for `wezterm-profile.ps1`)

If you keep the default `pwsh.exe` configuration in [wezterm.lua](wezterm.lua):

- [PowerShell 7 (`pwsh`)](https://github.com/PowerShell/PowerShell)
- [Starship](https://starship.rs/)
- [Carapace](https://carapace.sh/)
- [fd](https://github.com/sharkdp/fd) and [fzf](https://github.com/junegunn/fzf) (only needed for the `Find-Dir` function)

## Installation

### 1. Clone the repository

WezTerm loads its configuration from `~/.config/wezterm/` (on Windows: `%USERPROFILE%\.config\wezterm\`).

```powershell
git clone https://github.com/Eissen23/personal-wezterm-config.git "$HOME\.config\wezterm"
```

> **Note (macOS / Linux):** WezTerm also reads `~/.config/wezterm/wezterm.lua`. Clone to `~/.config/wezterm` and adjust the Windows-specific paths and `default_prog` as described below.

### 2. Update hardcoded paths

Several files currently reference `C:/Users/ADMIN/.config/wezterm/`. Update these paths to match your system (or replace them with your own paths):

- [wezterm.lua](wezterm.lua#L154-L160) — `config.default_prog`:
  Update `'C:/Users/ADMIN/.config/wezterm/wezterm-profile.ps1'` to your `~/.config/wezterm/wezterm-profile.ps1` path, or change `default_prog` to your preferred shell (e.g. `{'powershell.exe'}`, `{'cmd.exe'}`, or remove it to use WezTerm's default shell).
- [themes/tactical-noir.lua](themes/tactical-noir.lua#L57) — background image path:
  Update `'C:/Users/ADMIN/.config/wezterm/backgrounds/wezterm2.png'` to your local path.
- [themes/retrocode.lua](themes/retrocode.lua#L59) — background image path:
  Update `'C:/Users/ADMIN/.config/wezterm/backgrounds/wezterm.png'` to your local path.
- [wezterm-profile.ps1](wezterm-profile.ps1#L25-L30) — `Find-Dir`:
  Currently searches `D:\` with `fd . D:\ --type d | fzf`; change `D:\` to the drive or directory you want to search.

### 3. Launch WezTerm

Start WezTerm. On first launch, WezTerm will automatically clone `michaelbrusegard/tabline.wez` into its plugin cache.

## Customization

- **Switch themes**: Edit `local theme = themes['tactical-noir']` in [wezterm.lua](wezterm.lua#L29) to `'retrocode'` or `'tactical-noir'`.
- **Add a theme**: Create a new `.lua` file in [themes/](themes/) following the structure of [themes/tactical-noir.lua](themes/tactical-noir.lua), and register it in [themes/init.lua](themes/init.lua).
- **Window & font**: Adjust `config.font`, `config.font_size`, `config.window_background_opacity`, and the `gui-startup` size (`1600, 900`) in [wezterm.lua](wezterm.lua).
