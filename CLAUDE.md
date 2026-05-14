# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A personal WezTerm terminal configuration for Windows. The entire configuration lives in a single file: `wezterm.lua`. There is no build, no test suite, and no package manager — edits to `wezterm.lua` take effect when WezTerm reloads its config (automatic on save, or `Ctrl+Shift+R` to force).

## Structure of `wezterm.lua`

The file is organized into labeled banner sections. When making changes, place new settings in the matching section rather than appending to the end:

- **SHELLS** — `default_prog` and the `launch_menu` list. The default shell is Git Bash (`C:\Program Files\Git\bin\bash.exe`); PowerShell, cmd, and WSL Ubuntu-24.04 are alternatives offered by the launcher.
- **TAB TITLES** — a `format-tab-title` event handler that renders `<index>: <short-shell> <cwd-basename>`. The `shell_names` table maps process names (`bash`, `pwsh`, `wsl`, etc.) to short labels; add new shells there when extending the launch menu.
- **APPEARANCE** — color scheme, font, padding, tab bar style.
- **SCROLLBACK** — buffer line count.
- **KEYBINDINGS** — `config.keys`. Convention: `CTRL|SHIFT` for tab/pane/window actions; `CTRL|SHIFT|ALT` for pane resizing; bare `CTRL` only for font size and `Ctrl+Tab` tab cycling. Vim-style `h/j/k/l` is used for pane navigation. There are two split conventions: `|` / `_` prompt for shell via the launcher, while `\` / `-` split with the same shell as the current pane.
- **MOUSE** — right-click pastes from clipboard.

## Windows-specific notes

Paths in this file are hard-coded Windows paths with escaped backslashes (e.g. `'C:\\Program Files\\Git\\bin\\bash.exe'`). When editing path strings, keep the double-backslash form. The WSL entry uses `wsl.exe --distribution Ubuntu-24.04` — if the distro name changes, update both the launcher entry and any shell-name mapping.
