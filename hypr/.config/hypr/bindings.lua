-- ═════════════════════════════════════════════════════════════════════════════
-- UNIFIED HYPRLAND BINDINGS (Dotfiles + Omarchy Full Merge)
-- All Omarchy features and personal custom workflows merged with zero conflicts
-- ═════════════════════════════════════════════════════════════════════════════

-- ─── 1. Applications & Launchers ─────────────────────────────────────────────
o.bind("SUPER + RETURN", "Terminal (Alacritty)", "alacritty")
o.bind("SUPER + SPACE", "Omarchy menu", { menu = "root" })
o.bind("ALT + SPACE", "Apps menu", { menu = "apps" })
o.bind("SUPER + SHIFT + SPACE", "Toggle top bar", "omarchy-toggle-bar")

-- Web Browsers
o.bind("SUPER + B", "Web Browser (Default)", "gtk-launch $(xdg-settings get default-web-browser)")
o.bind("SUPER + SHIFT + B", "Web Browser (Default)", { omarchy = "browser" })
o.bind("SUPER + SHIFT + ALT + B", "Web Browser (Private)", { omarchy = "browser --private" })

-- File Managers
o.bind("SUPER + E", "File Manager (Dolphin)", "xdg-open ~")
o.bind("SUPER + SHIFT + F", "File Manager (Folio)", { omarchy = "files" })
o.bind("SUPER + ALT + SHIFT + F", "File Manager (cwd)", { omarchy = "files-cwd" })

-- Terminal multiplexers & tools
o.bind("SUPER + ALT + RETURN", "Tmux", { omarchy = "terminal-tmux" })
o.bind("SUPER + CTRL + RETURN", "Tmux Up", "omarchy-launch-terminal-tmux_up")
o.bind("SUPER + SHIFT + N", "Editor (Neovim)", { omarchy = "editor" })

-- Music & Media Apps
local function discord_shortcut(key)
  return function()
    hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL + SHIFT", key = key, state = "down", window = "class:^discord$" }))
    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = "CTRL + SHIFT", key = key, state = "up", window = "class:^discord$" }))
    end, { timeout = 50, type = "oneshot" })
  end
end

o.bind("SUPER + D", "Discord", { launch = "discord", focus = "^discord$" })
o.bind("SUPER + ALT + M", "Discord mute", discord_shortcut("M"), { locked = true })
o.bind("SUPER + ALT + D", "Discord deafen", discord_shortcut("D"), { locked = true })
o.bind_hold(
  "KP_Enter",
  "Push-to-talk (unmute mic)",
  "omarchy-mic-mode ptt-down",
  "Push-to-talk (mute mic)",
  "omarchy-mic-mode ptt-up",
  { locked = true }
)
o.bind("CTRL + SHIFT + KP_Enter", "Cycle microphone mode (Muted/PTT/On)", "omarchy-mic-mode cycle", { locked = true })
o.bind("SUPER + M", "Spotify", { omarchy = "spotify" })
o.bind("SUPER + SHIFT + ALT + M", "Music TUI (cliamp)", { tui = "cliamp", focus = true })

-- ─── 2. Web Apps & Services (Omarchy Ecosystem) ──────────────────────────────
o.bind("SUPER + SHIFT + A", "ChatGPT", { webapp = "https://chatgpt.com" })
o.bind("SUPER + SHIFT + ALT + A", "Grok", { webapp = "https://grok.com" })
o.bind("SUPER + SHIFT + Y", "YouTube", { webapp = "https://youtube.com/" })
o.bind("SUPER + SHIFT + ALT + G", "WhatsApp", { webapp = "https://web.whatsapp.com/", focus = true })
o.bind("SUPER + SHIFT + CTRL + G", "Google Messages", { webapp = "https://messages.google.com/web/conversations", focus = true })
o.bind("SUPER + SHIFT + X", "X (Twitter)", { webapp = "https://x.com/" })
o.bind("SUPER + SHIFT + ALT + X", "X Post", { webapp = "https://x.com/compose/post" })
o.bind("SUPER + SHIFT + O", "Obsidian", { launch = "obsidian", focus = "^obsidian$" })
o.bind("SUPER + SHIFT + W", "Omawrite", { launch = "omawrite" })
o.bind("SUPER + SHIFT + G", "Signal", { omarchy = "signal" })
o.bind("SUPER + SHIFT + D", "Docker TUI", { tui = "omarchy-launch-docker-tui" })
o.bind("SUPER + SHIFT + E", "Hey Email", { webapp = "https://app.hey.com" })
o.bind("SUPER + SHIFT + ALT + E", "New Email", { webapp = "https://app.hey.com/messages/new?display=standalone&new_window=true" })
o.bind("SUPER + ALT + SHIFT + C", "Hey Calendar", { webapp = "https://app.hey.com/calendar/weeks/" })
o.bind("SUPER + ALT + SHIFT + P", "Google Photos", { webapp = "https://photos.google.com/", focus = true })
o.bind("SUPER + ALT + SHIFT + S", "Google Maps", { webapp = "https://maps.google.com/", focus = true })

-- ─── 3. Window Management & Session ──────────────────────────────────────────
o.bind("SUPER + W", "Close window", hl.dsp.window.close())
o.bind("SUPER + CTRL + ESCAPE", "Force kill window", "hyprctl kill")
o.bind("SUPER + ALT + W", "Close all windows", "omarchy-hyprland-window-close-all")
o.bind("SUPER + SHIFT + V", "Windows VM", "windows-vm-smart-launch.sh")
o.bind("SUPER + CTRL + SHIFT + W", "Stop Windows VM", "windows-vm-stop.sh")

o.bind("SUPER + F", "Fullscreen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
o.bind("SUPER + X", "Maximize window", hl.dsp.window.fullscreen({ mode = "maximized" }))
o.bind("SUPER + ALT + F", "Maximize window (Full width)", "~/.local/bin/omarchy-window-full-width-toggle")
o.bind("SUPER + CTRL + F", "Tiled fullscreen", "omarchy-hyprland-window-tiled-fullscreen-toggle")
o.bind("SUPER + T", "Toggle floating", hl.dsp.window.float({ action = "toggle" }))
o.bind("SUPER + P", "Pin window", hl.dsp.window.pin())
o.bind("SUPER + ALT + P", "Pseudo window", hl.dsp.window.pseudo())
o.bind("SUPER + O", "Pop window out (float & pin)", "omarchy-hyprland-window-pop")

o.bind("SUPER + J", "Toggle window split", hl.dsp.layout("togglesplit"))
o.bind("SUPER + SHIFT + C", "Center window", hl.dsp.window.center())
o.bind("SUPER + U", "Focus urgent or last", hl.dsp.focus({ urgent_or_last = true }))
o.bind("SUPER + A", "Bring active window to top", hl.dsp.window.bring_to_top())

o.bind("SUPER + CTRL + L", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
o.bind("SUPER + ALT + L", "Toggle startup layout", "startup-layout toggle")
o.bind("SUPER + SHIFT + ALT + L", "Run startup layout now", "startup-layout now")
o.bind("SUPER + L", "Lock system", "omarchy-system-lock")
o.bind("SUPER + K", "Keybindings cheat sheet", "omarchy-menu-keybindings")
o.bind("SUPER + ALT + K", "Tmux keybindings", "omarchy-menu-tmux-keybindings")
o.bind("SUPER + CTRL + K", "Herdr keybindings", "omarchy-menu-herdr-keybindings")
o.bind("SUPER + SHIFT + P", "Power profile", "power-profile")

o.bind("SUPER + SHIFT + H", "System menu", { menu = "system" })
o.bind("CTRL + ALT + DELETE", "System menu", { menu = "system" })

-- Window width presets
o.bind("SUPER + ALT + Home", "Save window width", "omarchy-hyprland-window-width save")
o.bind("SUPER + Home", "Restore window width", "omarchy-hyprland-window-width restore")

-- Appearance toggles
o.bind("SUPER + BACKSPACE", "Toggle window transparency", "omarchy-hyprland-window-transparency-toggle")
o.bind("SUPER + SHIFT + BACKSPACE", "Toggle window gaps", "omarchy-hyprland-window-gaps-toggle")
o.bind("SUPER + CTRL + BACKSPACE", "Toggle single-window square aspect", "omarchy-hyprland-window-single-square-aspect-toggle")

-- ─── 4. Window Switching & Navigation ────────────────────────────────────────

o.bind("ALT + TAB", "Focus on next window", hl.dsp.window.cycle_next())
o.bind("ALT + SHIFT + TAB", "Focus on previous window", hl.dsp.window.cycle_next({ next = false }))

o.bind("SUPER + TAB", "Next workspace", hl.dsp.focus({ workspace = "m+1" }))
o.bind("SUPER + SHIFT + TAB", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }))
o.bind("SUPER + CTRL + TAB", "Former workspace", hl.dsp.focus({ workspace = "previous_per_monitor" }))

-- ─── 5. Scratchpad ───────────────────────────────────────────────────────────
o.bind("SUPER + SHIFT + M", "Minimize window to the dock", "omarchy-window-minimize")
o.bind("SUPER + CTRL + M", "Restore minimized windows on workspace", "omarchy-window-minimize --restore")
o.bind("SUPER + S", "Toggle Scratchpad", hl.dsp.workspace.toggle_special("scratchpad"))
o.bind("SUPER + ALT + S", "Move window to scratchpad", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }))
o.bind("SUPER + SHIFT + RETURN", "Move window to scratchpad", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }))

-- ─── 6. Groups & Stacking ────────────────────────────────────────────────────
o.bind("SUPER + G", "Toggle group", hl.dsp.group.toggle())
o.bind("SUPER + ALT + G", "Move out of group", hl.dsp.window.move({ out_of_group = true }))

o.bind("SUPER + ALT + TAB", "Next window in group", hl.dsp.group.next())
o.bind("SUPER + ALT + SHIFT + TAB", "Previous window in group", hl.dsp.group.prev())
o.bind("SUPER + ALT + mouse_down", "Next window in group", hl.dsp.group.next())
o.bind("SUPER + ALT + mouse_up", "Previous window in group", hl.dsp.group.prev())

for index = 1, 5 do
  o.bind("SUPER + ALT + code:" .. tostring(index + 9), "Switch to group window " .. index, hl.dsp.group.active({ index = index }))
end

-- ─── 7. Screenshots, Recording & OCR ─────────────────────────────────────────
o.bind("PRINT", "Screenshot full", "omarchy-capture-screenshot fullscreen")
o.bind("SUPER + SHIFT + S", "Screenshot select region", "omarchy-capture-screenshot region")
o.bind("SUPER + PRINT", "Screenshot window", "omarchy-capture-screenshot windows")
o.bind("SUPER + ALT + PRINT", "Color picker", "pkill hyprpicker || hyprpicker -a")
o.bind("SUPER + SHIFT + PRINT", "Color picker", "pkill hyprpicker || hyprpicker -a")
o.bind("SUPER + CTRL + PRINT", "Extract text (OCR)", "omarchy-capture-text")
o.bind("ALT + PRINT", "Screenrecording", "omarchy-capture-screenrecording --stop-recording || omarchy-menu toggle trigger.capture.screenrecord")
o.bind("SUPER + SHIFT + CTRL + ALT + C", "Screenrecording with no audio", "omarchy-capture-screenrecording")

-- ─── 8. Arrow Keys: Focus & Movement ─────────────────────────────────────────
o.bind("SUPER + LEFT", "Focus left", "~/.local/bin/omarchy-smart-focus l")
o.bind("SUPER + RIGHT", "Focus right", "~/.local/bin/omarchy-smart-focus r")
o.bind("SUPER + UP", "Focus up", "~/.local/bin/omarchy-smart-focus u")
o.bind("SUPER + DOWN", "Focus down", "~/.local/bin/omarchy-smart-focus d")

o.bind("SUPER + SHIFT + LEFT", "Move window left", hl.dsp.window.move({ direction = "l" }))
o.bind("SUPER + SHIFT + RIGHT", "Move window right", hl.dsp.window.move({ direction = "r" }))
o.bind("SUPER + SHIFT + UP", "Move window up", hl.dsp.window.move({ direction = "u" }))
o.bind("SUPER + SHIFT + DOWN", "Move window down", hl.dsp.window.move({ direction = "d" }))

-- Arrow Keys: Workspaces & Layout
o.bind("SUPER + CTRL + LEFT", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }))
o.bind("SUPER + CTRL + RIGHT", "Next workspace", hl.dsp.focus({ workspace = "m+1" }))
o.bind("SUPER + CTRL + UP", "Toggle window split", hl.dsp.layout("togglesplit"))
o.bind("SUPER + CTRL + DOWN", "Center window", hl.dsp.window.center())

o.bind("SUPER + CTRL + SHIFT + LEFT", "Move window to prev workspace", hl.dsp.window.move({ workspace = "m-1" }))
o.bind("SUPER + CTRL + SHIFT + RIGHT", "Move window to next workspace", hl.dsp.window.move({ workspace = "m+1" }))
o.bind("SUPER + CTRL + SHIFT + UP", "Toggle single-window square aspect", "omarchy-hyprland-window-single-square-aspect-toggle")
o.bind("SUPER + CTRL + SHIFT + DOWN", "Restore window width", "omarchy-hyprland-window-width restore")

-- Arrow Keys: Resize & Swap
o.bind("SUPER + ALT + LEFT", "Resize left", hl.dsp.window.resize({ x = -60, y = 0, relative = true }), { repeating = true })
o.bind("SUPER + ALT + RIGHT", "Resize right", hl.dsp.window.resize({ x = 60, y = 0, relative = true }), { repeating = true })
o.bind("SUPER + ALT + UP", "Resize up", hl.dsp.window.resize({ x = 0, y = -60, relative = true }), { repeating = true })
o.bind("SUPER + ALT + DOWN", "Resize down", hl.dsp.window.resize({ x = 0, y = 60, relative = true }), { repeating = true })

o.bind("SUPER + ALT + SHIFT + LEFT", "Swap window left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + ALT + SHIFT + RIGHT", "Swap window right", hl.dsp.window.swap({ direction = "r" }))
o.bind("SUPER + ALT + SHIFT + UP", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + ALT + SHIFT + DOWN", "Swap window down", hl.dsp.window.swap({ direction = "d" }))

-- Arrow Keys: Move Into Group
o.bind("SUPER + CTRL + ALT + LEFT", "Move window to group on left", hl.dsp.window.move({ into_group = "l" }))
o.bind("SUPER + CTRL + ALT + RIGHT", "Move window to group on right", hl.dsp.window.move({ into_group = "r" }))
o.bind("SUPER + CTRL + ALT + UP", "Move window to group on top", hl.dsp.window.move({ into_group = "u" }))
o.bind("SUPER + CTRL + ALT + DOWN", "Move window to group on bottom", hl.dsp.window.move({ into_group = "d" }))

-- Granular resize shortcuts
o.bind("SUPER + code:20", "Expand window left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
o.bind("SUPER + code:21", "Shrink window left", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
o.bind("SUPER + SHIFT + code:20", "Shrink window up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
o.bind("SUPER + SHIFT + code:21", "Expand window down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))

-- ─── 9. Monitors & Multi-Display ─────────────────────────────────────────────
o.bind("SUPER + COMMA", "Focus left monitor", hl.dsp.focus({ monitor = "l" }))
o.bind("SUPER + PERIOD", "Focus right monitor", hl.dsp.focus({ monitor = "r" }))
o.bind("SUPER + SHIFT + COMMA", "Move workspace to left monitor", o.workspaces.move_to_monitor("l"))
o.bind("SUPER + SHIFT + PERIOD", "Move workspace to right monitor", o.workspaces.move_to_monitor("r"))
o.bind("SUPER + ALT + COMMA", "Move window to left monitor", o.workspaces.move_window_to_monitor("l"))
o.bind("SUPER + ALT + PERIOD", "Move window to right monitor", o.workspaces.move_window_to_monitor("r"))

o.bind("SUPER + Q", "Focus next monitor", hl.dsp.focus({ monitor = "+1" }))
o.bind("SUPER + SHIFT + Q", "Move window to next monitor", o.workspaces.move_window_to_monitor("+1"))

o.bind("SUPER + KP_Multiply", "Monitor scaling up", "omarchy-hyprland-monitor-scaling up")
o.bind("SUPER + KP_Divide", "Monitor scaling down", "omarchy-hyprland-monitor-scaling down")
o.bind("SUPER + CTRL + Delete", "Toggle laptop display", "omarchy-hyprland-monitor-internal toggle")
o.bind("SUPER + CTRL + ALT + Delete", "Toggle laptop display mirroring", "omarchy-hyprland-monitor-internal-mirror toggle")

-- ─── 10. Workspaces (1-10) & Mouse ───────────────────────────────────────────
for ws = 1, 10 do
  local key = tostring(ws % 10)
  o.bind("SUPER + " .. key, "Switch to workspace " .. ws, o.workspaces.focus(ws))
  o.bind("SUPER + SHIFT + " .. key, "Move window to workspace " .. ws, o.workspaces.move_window(ws))
  o.bind("SUPER + SHIFT + ALT + " .. key, "Move window silently to workspace " .. ws, o.workspaces.move_window(ws, false))
end

o.bind("SUPER + mouse_down", "Next workspace", hl.dsp.focus({ workspace = "m+1" }))
o.bind("SUPER + mouse_up", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }))
o.bind("SUPER + mouse:272", "Move window", hl.dsp.window.drag(), { mouse = true })
o.bind("SUPER + mouse:273", "Resize window", hl.dsp.window.resize(), { mouse = true })

-- ─── 11. Media, Hardware & Volume Controls ───────────────────────────────────
o.bind("XF86AudioPlay", "Play media", "~/.local/bin/omarchy-media PlayPause", { locked = true })
o.bind("SUPER + ALT + SPACE", "Play/Pause media", "~/.local/bin/omarchy-media PlayPause", { locked = true })
o.bind("XF86AudioPause", "Pause media", "~/.local/bin/omarchy-media PlayPause", { locked = true })
o.bind("XF86AudioNext", "Next track", "~/.local/bin/omarchy-media Next", { locked = true })
o.bind("XF86AudioPrev", "Previous track", "~/.local/bin/omarchy-media Previous", { locked = true })

o.bind("XF86AudioRaiseVolume", "Volume up", "~/.local/bin/omarchy-audio-output-volume raise", { locked = true, repeating = true })
o.bind("XF86AudioLowerVolume", "Volume down", "~/.local/bin/omarchy-audio-output-volume lower", { locked = true, repeating = true })
o.bind("XF86AudioMute", "Mute audio", "~/.local/bin/omarchy-audio-output-volume mute-toggle", { locked = true })
o.bind("XF86AudioMicMute", "Mute microphone", "omarchy-audio-input-mute", { locked = true })

o.bind("ALT + XF86AudioRaiseVolume", "Volume up precise (+1%)", "~/.local/bin/omarchy-audio-output-volume +1", { locked = true, repeating = true })
o.bind("ALT + XF86AudioLowerVolume", "Volume down precise (-1%)", "~/.local/bin/omarchy-audio-output-volume -1", { locked = true, repeating = true })
o.bind("SHIFT + XF86AudioMute", "Switch audio output", "omarchy-audio-output-switch", { locked = true })
o.bind("SHIFT + XF86AudioPause", "Switch media source", "omarchy-audio-source-switch", { locked = true })
o.bind("SHIFT + XF86AudioPlay", "Switch media source", "omarchy-audio-source-switch", { locked = true })

-- Brightness Controls
o.bind("XF86MonBrightnessUp", "Brightness up", "omarchy-brightness-display +5%", { locked = true, repeating = true })
o.bind("XF86MonBrightnessDown", "Brightness down", "omarchy-brightness-display 5%-", { locked = true, repeating = true })
o.bind("ALT + XF86MonBrightnessUp", "Brightness up precise (+1%)", "omarchy-brightness-display +1%", { locked = true, repeating = true })
o.bind("ALT + XF86MonBrightnessDown", "Brightness down precise (-1%)", "omarchy-brightness-display 1%-", { locked = true, repeating = true })
o.bind("SHIFT + XF86MonBrightnessUp", "Brightness maximum", "omarchy-brightness-display 100%", { locked = true, repeating = true })
o.bind("SHIFT + XF86MonBrightnessDown", "Brightness minimum", "omarchy-brightness-display 1%", { locked = true, repeating = true })

-- Tuxedo RGB Keyboard backlight
o.bind("XF86KbdBrightnessUp", "Keyboard brightness up", "TuxedoRGBKeyboard.sh up", { locked = true, repeating = true })
o.bind("XF86KbdBrightnessDown", "Keyboard brightness down", "TuxedoRGBKeyboard.sh down", { locked = true, repeating = true })
o.bind("XF86KbdLightOnOff", "Keyboard light toggle", "TuxedoRGBKeyboard.sh toggle", { locked = true })

-- Touchpad hardware controls
o.bind_toggle("XF86TouchpadToggle", "Toggle touchpad", "touchpad", { locked = true })
o.bind("XF86TouchpadOn", "Enable touchpad", "omarchy-toggle-touchpad on", { locked = true })
o.bind("XF86TouchpadOff", "Disable touchpad", "omarchy-toggle-touchpad off", { locked = true })

-- PageUp/PageDown media & volume
o.bind("SUPER + Page_Down", "Volume up", "~/.local/bin/omarchy-audio-output-volume raise", { repeating = true })
o.bind("SUPER + Page_Up", "Volume down", "~/.local/bin/omarchy-audio-output-volume lower", { repeating = true })
o.bind("SUPER + ALT + Page_Down", "Seek forward 10s", "~/.local/bin/omarchy-media Seek int64:10000000", { repeating = true })
o.bind("SUPER + ALT + Page_Up", "Seek backward 10s", "~/.local/bin/omarchy-media Seek int64:-10000000", { repeating = true })
o.bind("SUPER + CTRL + Page_Down", "Next track", "~/.local/bin/omarchy-media Next")
o.bind("SUPER + CTRL + Page_Up", "Previous track", "~/.local/bin/omarchy-media Previous")

-- ─── 12. Omarchy Utilities, Menus & Panels ───────────────────────────────────
o.bind("SUPER + ESCAPE", "System menu", { menu = "system" })
o.bind("XF86PowerOff", "Power menu", { menu = "system" }, { locked = true })
o.bind("SUPER + CTRL + SPACE", "Background switcher", { menu = "background" })
o.bind("SUPER + SHIFT + CTRL + SPACE", "Theme menu", { menu = "theme" })
o.bind("SUPER + CTRL + E", "Emojis", { panel = "omarchy.emojis" })
o.bind("SUPER + CTRL + Q", "Calculator", "omacalc")
o.bind("XF86Calculator", "Calculator", "omacalc")
o.bind("SUPER + CTRL + S", "Share menu", { menu = "share" })
o.bind("SUPER + CTRL + C", "Capture menu", { menu = "capture" })
o.bind("SUPER + CTRL + O", "Toggle menu", { menu = "toggle" })
o.bind("SUPER + CTRL + H", "Hardware menu", { menu = "hardware" })

-- Quick Panels
o.bind("SUPER + CTRL + A", "Audio panel", { panel = "omarchy.audio" })
o.bind("SUPER + CTRL + B", "Bluetooth panel", { panel = "omarchy.bluetooth" })
o.bind("SUPER + ALT + B", "Bluetooth sound control panel", { panel = "sups.bluetooth-sound-control" })
o.bind("SUPER + CTRL + D", "Display panel", { panel = "omarchy.monitor" })
o.bind("SUPER + CTRL + ALT + D", "Calendar panel", { panel = "omarchy.clock" })
o.bind("SUPER + CTRL + W", "Network panel", { panel = "omarchy.network" })
o.bind("SUPER + CTRL + P", "Power panel", { panel = "omarchy.power" })
o.bind("SUPER + CTRL + T", "Activity (btop)", { tui = "btop" })
o.bind("SUPER + SHIFT + CTRL + A", "AI Agent picker", "omarchy-agent --pick")
o.bind("SUPER + SHIFT + CTRL + X", "Agents panel", { panel = "omarchy.agents" })
o.bind("SUPER + code:49", "Toggle Quake console", hl.dsp.workspace.toggle_special("qconsole"))
o.bind("SUPER + SHIFT + code:49", "Move window to Quake console", hl.dsp.window.move({ workspace = "special:qconsole", follow = false }))

-- Right bar panel numbers 1-9
for panel = 1, 9 do
  o.bind(
    "SUPER + CTRL + code:" .. tostring(panel + 9),
    "Bar panel " .. panel,
    "omarchy-shell -q shell togglePanelAt right " .. panel
  )
end

-- Reminders & Notifications
o.bind("SUPER + CTRL + R", "Set reminder", { menu = "reminder-set" })
o.bind("SUPER + CTRL + ALT + R", "Show reminders", "omarchy-reminder show")
o.bind("SUPER + SHIFT + CTRL + R", "Clear reminders", "omarchy-reminder clear")

o.bind("SUPER + CTRL + ALT + T", "Show time notification", "omarchy-notification-time")
o.bind("SUPER + CTRL + ALT + B", "Show battery notification", "omarchy-notification-battery")
o.bind("SUPER + CTRL + ALT + W", "Toggle weather notification", "omarchy-notification-weather")

-- Notification controls
o.bind_toggle("SUPER + CTRL + N", "Toggle nightlight", "nightlight")
o.bind_toggle("SUPER + CTRL + I", "Toggle locking on idle", "idle")
o.bind_toggle("SUPER + CTRL + COMMA", "Toggle silencing notifications", "notification-silencing")
o.bind("SUPER + CTRL + G", "Toggle glassy windows", "omarchy-hyprland-toggle window-glassy")
o.bind("SUPER + SHIFT + ALT + COMMA", "Open notification history", "omarchy-shell notifications showHistory")

-- Transcode & Dictation
o.bind("SUPER + CTRL + PERIOD", "Transcode menu", "omarchy-transcode")
local dictation_file = io.open(require("default.hypr.paths").config_home .. "/omarchy/defaults/dictation", "r")
local dictation_backend = dictation_file and dictation_file:read("*l")
if dictation_file then
  dictation_file:close()
end
if dictation_backend and dictation_backend:match("^[a-z0-9][a-z0-9-]*$") and o.cmd_present(dictation_backend) then
  o.bind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold(
    "F9",
    "Start dictation (push-to-talk)",
    "omarchy-dictation start",
    "Stop dictation (push-to-talk)",
    "omarchy-dictation stop"
  )
end

-- Zoom factor controls
o.bind("SUPER + CTRL + Z", "Zoom in", function()
  local zoom = hl.get_config("cursor.zoom_factor") or 1
  hl.config({ cursor = { zoom_factor = zoom + 1 } })
end)
o.bind("SUPER + CTRL + SHIFT + Z", "Zoom out", function()
  local zoom = hl.get_config("cursor.zoom_factor") or 1
  if zoom > 1 then
    hl.config({ cursor = { zoom_factor = zoom - 1 } })
  end
end)
o.bind("SUPER + CTRL + ALT + Z", "Reset zoom", function()
  hl.config({ cursor = { zoom_factor = 1 } })
end)

-- Clipboard shortcuts
o.bind("SUPER + V", "Clipboard manager", { panel = "omarchy.clipboard" })
o.bind("SUPER + CTRL + V", "Clear clipboard", "omarchy-shell shell call omarchy.clipboard confirmClearHistory '' && wl-copy -c && omarchy-shell osd show '{\"icon\":\"󰅍\",\"message\":\"Clipboard Cleared\"}'")

-- Hardware Lid Switch
o.bind("switch:on:Lid Switch", nil, "omarchy-system-lid-close", { locked = true })
o.bind("switch:off:Lid Switch", nil, "omarchy-hyprland-monitor-clamshell", { locked = true })

-- ─── 13. Dynamic Selection Capture Layer ─────────────────────────────────────
local selection_layers = 0
local selection_keys = {
  ["RETURN"] = "--take-window",
  ["CTRL + RETURN"] = "--take-fullscreen",
  ["TAB"] = "--select-window next",
  ["CTRL + TAB"] = "--select-window prev",
  ["LEFT"] = "--select-window left",
  ["RIGHT"] = "--select-window right",
  ["UP"] = "--select-window up",
  ["DOWN"] = "--select-window down",
}
local selection_binds = {}

local function selection_bind_alive(keybind)
  return keybind ~= nil and tostring(keybind) ~= "HL.Keybind(expired)"
end

hl.on("layer.opened", function(layer)
  if layer.namespace == "selection" then
    selection_layers = selection_layers + 1
    if selection_layers == 1 then
      for keys, mode in pairs(selection_keys) do
        if not selection_bind_alive(selection_binds[keys]) then
          selection_binds[keys] = hl.bind(keys, hl.dsp.exec_cmd("omarchy-capture-region " .. mode))
        end
        selection_binds[keys]:set_enabled(true)
      end
    end
  end
end)

hl.on("layer.closed", function(layer)
  if layer.namespace == "selection" and selection_layers > 0 then
    selection_layers = selection_layers - 1
    if selection_layers == 0 then
      for _, keybind in pairs(selection_binds) do
        if selection_bind_alive(keybind) then
          keybind:set_enabled(false)
        end
      end
    end
  end
end)
