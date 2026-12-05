-- ==== WAYWALL GENERIC CONFIG ====
local main = require("main")

local remaps = require("remaps")

local cfg = {
  debug_text = false,

  -- ==== LOOKS ====
  resolution = { 3840, 2160 },

  bg_col = "#000000",
  toggle_bg_picture = false,
  text_col = "#FFFFFF",
  pie_chart_1 = "#EC6E4E",
  pie_chart_2 = "#46CE66",
  pie_chart_3 = "#E446C4",

  ninbot_anchor = {
    position = "topright", -- topleft, top, topright, left, right, bottomleft, bottomright
    x = 0,
    y = 260, -- offset
  },
  ninbot_opacity = 1, -- 0 to 1

  -- ==== ALTERNATIVE RESOLUTIONS ====
  thin_res = { 680, 2160 },
  wide_res = { 3840, 600 },
  tall_res = { 384, 16384 },

  -- ==== MIRRORS ====
  e_count = { enabled = true, x = 2680, y = 600, size = 10, colorkey = false, show_c = false },

  thin_pie = { enabled = true, x = 2400, y = 800, size = 8, colorkey = false }, -- Turning off colorkeying also maintains the original pie chart's dimensions and shows the percentages
  tall_pie = { enabled = true, x = 2400, y = 800, size = 8, colorkey = false }, -- Leave same as thin for seamlessness

  thin_percent = { enabled = false, x = 2600, y = 1700, size = 12 },
  tall_percent = { enabled = false, x = 2600, y = 1700, size = 12 }, -- Leave same as thin for seamlessness
  percentages_match_text = false, -- Enabling this makes the percentages match the text color rather than the pie colors

  measuring_window = { x = 30, y = 340, size = 20 },
  stretched_measure = false,

  -- ==== MACROS ====
  -- resolution changes
  thin = { key = "*-Alt_L", f3_safe = false, ingame_only = true },
  wide = { key = "*-Y", f3_safe = true, ingame_only = true },
  tall = { key = "*-F4", f3_safe = false, ingame_only = false },

  -- startup actions
  toggle_fullscreen_key = "Shift-O",
  launch_paceman_key = "Shift-P",

  -- during game actions
  toggle_ninbot_key = "*-1",
  toggle_remaps_key = "Home",

  -- ==== KEYBOARD ====
  xkb_config = { -- set any setting to nil if unwanted
    enabled = false,
    layout = "mc", -- ~/.config/xkb/symbols/mc
    rules = nil, -- ~/.config/xkb/rules/...
    variant = "basic",
    options = "caps:none",
  },
  remaps_text_config = { text = "chat mode", x = 200, y = 200, size = 4, color = "#000000" },

  -- ==== MISC ====
  sens_change = { enabled = true, normal = 3.35544336, tall = 0.2263562, raw_input = false }, -- setting raw_input to true will enable sens changing via maccel
  enable_resize_animations = false,
}

return main(cfg, remaps)
