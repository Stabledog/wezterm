local wezterm = require 'wezterm'
local act = wezterm.action

local config = wezterm.config_builder()

-- ============================================================
-- SHELLS
-- ============================================================

config.default_prog = { 'C:\\Program Files\\Git\\bin\\bash.exe', '-i', '-l' }

local launch_menu = {
  { label = 'Git Bash',   args = { 'C:\\Program Files\\Git\\bin\\bash.exe', '-i', '-l' } },
  { label = 'PowerShell', args = { 'pwsh.exe', '-NoLogo' } },
  { label = 'cmd',        args = { 'cmd.exe' } },
  { label = 'WSL (Ubuntu-24.04)', args = { 'wsl.exe', '--distribution', 'Ubuntu-24.04' } },
}
config.launch_menu = launch_menu

-- ============================================================
-- TAB TITLES  (show the shell name, not the full exe path)
-- ============================================================

wezterm.on('format-tab-title', function(tab, tabs, panes, cfg, hover, max_width)
  local pane = tab.active_pane
  local title = pane.title

  -- Simplify common shell names
  local shell_names = {
    ['bash']  = 'bash',
    ['pwsh']  = 'PS',
    ['powershell'] = 'PS',
    ['cmd']   = 'CMD',
    ['wsl']   = 'WSL',
    ['ubuntu'] = 'WSL',
  }
  local exe = pane.foreground_process_name:match('([^/\\]+)%.?[^/\\]*$') or ''
  exe = exe:lower()
  local short = shell_names[exe] or exe

  -- Show index + shell + working dir basename
  local cwd = pane.current_working_dir
  local dir = ''
  if cwd then
    dir = cwd.file_path:match('([^/\\]+)[/\\]?$') or ''
  end

  local label = string.format('%d: %s  %s', tab.tab_index + 1, short, dir)
  return wezterm.truncate_right(label, max_width)
end)

-- ============================================================
-- APPEARANCE
-- ============================================================

config.color_scheme = 'Tomorrow Night'
config.font = wezterm.font('Cascadia Code', { weight = 'Regular' })
config.font_size = 11.0
config.window_background_opacity = 1.0
config.enable_tab_bar = true
config.use_fancy_tab_bar = false   -- simpler retro bar, easy to read
config.tab_bar_at_bottom = false
config.window_padding = { left = 4, right = 4, top = 4, bottom = 4 }

-- ============================================================
-- SCROLLBACK
-- ============================================================

config.scrollback_lines = 10000

-- ============================================================
-- KEYBINDINGS
-- ============================================================
-- Defaults are mostly fine; these add the most-needed extras.
-- Adjust freely once you've had hands on keyboard.

config.keys = {

  -- Launch menu (pick your shell)
  { key = 't', mods = 'CTRL|SHIFT', action = act.ShowLauncherArgs { flags = 'LAUNCH_MENU_ITEMS' } },

  -- New tab with default shell
  { key = 'n', mods = 'CTRL|SHIFT', action = act.SpawnTab 'CurrentPaneDomain' },

  -- Split pane — prompt for shell via launcher
  { key = '|', mods = 'CTRL|SHIFT', action = act.ShowLauncherArgs { flags = 'LAUNCH_MENU_ITEMS', title = 'Split Right' } },
  { key = '_', mods = 'CTRL|SHIFT', action = act.ShowLauncherArgs { flags = 'LAUNCH_MENU_ITEMS', title = 'Split Down'  } },

  -- Split with SAME shell as current pane
  { key = '\\', mods = 'CTRL|SHIFT', action = act.SplitHorizontal  { domain = 'CurrentPaneDomain' } },
  { key = '-',  mods = 'CTRL|SHIFT', action = act.SplitVertical    { domain = 'CurrentPaneDomain' } },

  -- Navigate panes (vim-style)
  { key = 'h', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Left'  },
  { key = 'l', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Right' },
  { key = 'k', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Up'    },
  { key = 'j', mods = 'CTRL|SHIFT', action = act.ActivatePaneDirection 'Down'  },

  -- Resize panes
  { key = 'LeftArrow',  mods = 'CTRL|SHIFT|ALT', action = act.AdjustPaneSize { 'Left',  5 } },
  { key = 'RightArrow', mods = 'CTRL|SHIFT|ALT', action = act.AdjustPaneSize { 'Right', 5 } },
  { key = 'UpArrow',    mods = 'CTRL|SHIFT|ALT', action = act.AdjustPaneSize { 'Up',    5 } },
  { key = 'DownArrow',  mods = 'CTRL|SHIFT|ALT', action = act.AdjustPaneSize { 'Down',  5 } },

  -- Zoom current pane (toggle fullscreen within window)
  { key = 'z', mods = 'CTRL|SHIFT', action = act.TogglePaneZoomState },

  -- Tab navigation
  { key = 'Tab',       mods = 'CTRL',       action = act.ActivateTabRelative(1)  },
  { key = 'Tab',       mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },
  { key = 'PageUp',   mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },
  { key = 'PageDown', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(1)  },

  -- Close pane / tab
  { key = 'w', mods = 'CTRL|SHIFT', action = act.CloseCurrentPane { confirm = true } },

  -- Scrollback search
  { key = 'f', mods = 'CTRL|SHIFT', action = act.Search { CaseSensitiveString = '' } },

  -- Copy / paste
  { key = 'c', mods = 'CTRL|SHIFT', action = act.CopyTo 'Clipboard' },
  { key = 'v', mods = 'CTRL|SHIFT', action = act.PasteFrom 'Clipboard' },

  -- Font size
  { key = '=', mods = 'CTRL', action = act.IncreaseFontSize },
  { key = '-', mods = 'CTRL', action = act.DecreaseFontSize },
  { key = '0', mods = 'CTRL', action = act.ResetFontSize    },
}

-- ============================================================
-- MOUSE
-- ============================================================

config.mouse_bindings = {
  -- Right-click pastes (like most terminals)
  {
    event = { Down = { streak = 1, button = 'Right' } },
    mods  = 'NONE',
    action = act.PasteFrom 'Clipboard',
  },
}

return config
