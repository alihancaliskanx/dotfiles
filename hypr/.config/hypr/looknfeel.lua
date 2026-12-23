-- Personal look and feel overrides for Hyprland

-- Qt / KDE application theming (Dolphin, Kate, Ark, etc.)
hl.env("QT_QPA_PLATFORMTHEME", "kde")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_MENU_PREFIX", "plasma-")

hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 10,
    border_size = 1,
  },

  dwindle = {
    preserve_split = true,
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    background_color = "rgb(101010)",
  },
})

-- ─── Window Rules ────────────────────────────────────────────────────────────
o.window("pavucontrol", { float = true })
o.window("nm-connection-editor", { float = true })
o.window("blueman-manager", { float = true })
o.window("org.kde.polkit-kde-authentication-agent-1", { float = true })
o.window("xfreerdp", { tile = true })
o.window({ title = "^(Open File|Save File|Save As|Open Folder)$" }, { float = true })
o.window({ title = "^(Picture-in-Picture)$" }, { float = true, pin = true, size = "480 270" })

-- Bring minimized windows back to the active workspace when focused from launcher/shortcuts
local minimized_overlay_open = false
hl.on("workspace.special_active", function(ws)
  minimized_overlay_open = ws ~= nil and ws.name == "special:minimized"
end)

hl.on("window.active", function(window)
  if not (window and window.workspace and window.workspace.name == "special:minimized") then
    return
  end
  local ws = hl.get_active_workspace()
  if not (ws and ws.id and ws.id > 0) then
    return
  end

  local target = "address:" .. window.address
  local dest = tostring(ws.id)
  local tags = window.tags or {}
  hl.timer(function()
    for _, tag in ipairs(tags) do
      if type(tag) == "string" and tag:match("^omarchy%-minimized%-from%-%d+$") then
        hl.dispatch(hl.dsp.window.tag({ tag = "-" .. tag, window = target }))
      end
    end
    hl.dispatch(hl.dsp.window.move({ workspace = dest, follow = false, window = target }))
    if minimized_overlay_open then
      hl.dispatch(hl.dsp.workspace.toggle_special("minimized"))
    end
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = target }))
    hl.dispatch(hl.dsp.focus({ window = target }))
  end, { timeout = 1, type = "oneshot" })
end)

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.
