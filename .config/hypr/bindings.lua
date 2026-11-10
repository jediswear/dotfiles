-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

o.bind("SUPER + SHIFT + ALT + SPACE", "Omarchy menu", "omarchy-menu toggle")

hl.unbind("ALT + SPACE")
o.bind("ALT + SPACE", "ChatGPT", "~/toggle-chatgpt.sh")

-- Replace default swap window up/down
hl.unbind("SUPER + SHIFT + UP")
hl.unbind("SUPER + SHIFT + DOWN")
o.bind("SUPER + SHIFT + UP", "Move window to up monitor", hl.dsp.window.move({ monitor = "+1" }))
o.bind("SUPER + SHIFT + DOWN", "Move window to down monitor", hl.dsp.window.move({ monitor = "-1" }))
o.bind("CTRL + grave", "Next app instance", hl.dsp.window.cycle_next())

-- Use global workspace numbers on every monitor instead of Omarchy's slots.
for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  local target = tostring(workspace)
  o.rebind("SUPER + " .. key, "Switch to workspace " .. target,
    hl.dsp.focus({ workspace = target }))
  o.rebind("SUPER + SHIFT + " .. key, "Move window to workspace " .. target,
    hl.dsp.window.move({ workspace = target, follow = true }))
  o.rebind("SUPER + SHIFT + ALT + " .. key, "Move window silently to workspace " .. target,
    hl.dsp.window.move({ workspace = target, follow = false }))
end

-- Replace default move window into group left/right
hl.unbind("SUPER + ALT + RIGHT")
hl.unbind("SUPER + ALT + LEFT")
o.bind("SUPER + ALT + RIGHT", "Next workspace", hl.dsp.focus({ workspace = "e+1" }))
o.bind("SUPER + ALT + LEFT", "Prev workspace", hl.dsp.focus({ workspace = "e-1" }))

hl.unbind("SUPER + CTRL + B")
o.bind("SUPER + A", "Bluetooth controls", "omarchy-shell shell toggle omarchy.bluetooth")

o.bind("CTRL + SHIFT + SPACE", "Switch keyboard layout", "hyprctl switchxkblayout all next")
o.bind("CTRL + SHIFT + ALT + SPACE", "Reset keyboard layout", "hyprctl switchxkblayout all 0")

-- Open terminal, browser, Obsidian, WebStorm, Telegram and restart makiman service.
hl.unbind("SUPER + P")
o.bind("SUPER + P", "Prepare work session", function()
  -- Move the terminal to workspace 5 once its window has opened
  local subscription
  subscription = hl.on("window.open", function(window)
    if window.class == "foot" then
      subscription:remove()
      hl.dispatch(hl.dsp.window.move({ workspace = "5", follow = false, window = window }))
    end
  end)

  hl.dispatch(hl.dsp.exec_cmd("restart-makiman & omarchy-launch-browser; launch-obsidian; launch-telegram; launch-webstorm; omarchy-launch-terminal"))
end)

o.bind("SUPER + ALT + M", "Restart makiman", "restart-makiman")

o.bind("SUPER + SHIFT + T", "Telegram", "launch-telegram")

hl.unbind("SUPER + SHIFT + O")
o.bind("SUPER + SHIFT + O", "Obsidian", "launch-obsidian")

hl.unbind("SUPER + SHIFT + N")
o.bind("SUPER + SHIFT + N", "Editor", "launch-webstorm")

-- Keyboard passthrough for Citrix/VMs: disables all other bindings until exited
-- o.bind("SUPER + GRAVE", "Enter keyboard passthrough (Citrix/VMs)", function()
--   hl.dispatch(hl.dsp.submap("passthrough"))
--   hl.dispatch(hl.dsp.exec_cmd("notify-send 'Keyboard passthrough ON' 'Press SUPER+SHIFT+\\` to exit'"))
-- end)

-- hl.define_submap("passthrough", function()
--   hl.bind("SUPER + SHIFT + GRAVE", function()
--     hl.dispatch(hl.dsp.submap("reset"))
--     hl.dispatch(hl.dsp.exec_cmd("notify-send 'Keyboard passthrough OFF'"))
--   end)
-- end)

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end
