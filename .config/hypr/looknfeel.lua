-- Change the default Omarchy look'n'feel.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })

hl.config({
  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 0,
    col = {
      inactive_border = "rgba(75737360)",
      active_border = "rgba(0078d4ff)",
    },
  },

  decoration = {
    rounding = 8,

    blur = {
      enabled = true,
      size = 12,
      passes = 3,
      noise = 0.03,
      vibrancy = 0.7,
      vibrancy_darkness = 1,
      contrast = 1.5,
      brightness = 0.6
    },

    shadow = {
      enabled = false,
    },

    dim_inactive = true,
    dim_strength = 0.3,
  },
})

-- mako blur
hl.layer_rule({ match = { namespace = "notifications" }, blur = true, ignore_alpha = 0.3 })

-- omarchy menu blur (ignore_alpha > scrim-alpha so only the card is blurred)
hl.layer_rule({ match = { namespace = "omarchy-menu" }, blur = true, ignore_alpha = 0.6 })

-- The bar surface spans the screen; skip its transparent area when blurring.
hl.layer_rule({ match = { namespace = "omarchy-bar" }, blur = true, ignore_alpha = 0.3 })

-- Dock shelf: low ignore_alpha so the blur follows its anti-aliased rounded edges
hl.layer_rule({ match = { namespace = "^omarchy-dock$" }, ignore_alpha = 0.6 })

-- disable rounding for all windows
o.window(".*", { rounding = 0 })

-- style floating windows
o.window({ float = true }, { rounding = 8, border_size = 1 })

-- Slide workspaces into place after a swipe instead of snapping
-- speed is in 100ms units: higher is slower
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "easeOutQuint", style = "slide" })

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.
