local cat = function(...)
  return table.concat({ ... }, " + ")
end

-- keys
local super = "SUPER"
local shift = "SHIFT"
local enter = "RETURN"
local space = "SPACE"
local ctrl = "CONTROL"
local alt = "ALT"
local lclick = "mouse:272"
local rclick = "mouse:273"

-- programs
local terminal = "ghostty"
local launcher = "noctalia msg panel-toggle launcher"
local screenshot_selection = "grim -g \"$(slurp)\" ~/Pictures/Screenshots/pic-selected-\"$(date '+%y%m%d-%H%M-%S').png\""

hl.bind(cat(super, shift, "E"), hl.dsp.exit())

-- programs
hl.bind(cat(super, enter), hl.dsp.exec_cmd(terminal))
hl.bind(cat(alt, space), hl.dsp.exec_cmd(launcher))
hl.bind(cat(super, shift, "4"), hl.dsp.exec_cmd(screenshot_selection))

-- windows
hl.bind(cat(super, "Q"), hl.dsp.window.close())

hl.bind(cat(super, "H"), hl.dsp.focus({ direction = "left" }))
hl.bind(cat(super, "J"), hl.dsp.focus({ direction = "down" }))
hl.bind(cat(super, "K"), hl.dsp.focus({ direction = "up" }))
hl.bind(cat(super, "L"), hl.dsp.focus({ direction = "right" }))

hl.bind(cat(super, shift, "H"), hl.dsp.window.move({ direction = "left" }))
hl.bind(cat(super, shift, "J"), hl.dsp.window.move({ direction = "down" }))
hl.bind(cat(super, shift, "K"), hl.dsp.window.move({ direction = "up" }))
hl.bind(cat(super, shift, "L"), hl.dsp.window.move({ direction = "right" }))

local resizeBy = 50
hl.bind(cat(super, alt, "H"), hl.dsp.window.resize({ x = -resizeBy, y = 0, relative = true }))
hl.bind(cat(super, alt, "J"), hl.dsp.window.resize({ x = 0, y = -resizeBy, relative = true }))
hl.bind(cat(super, alt, "K"), hl.dsp.window.resize({ x = 0, y = resizeBy, relative = true }))
hl.bind(cat(super, alt, "L"), hl.dsp.window.resize({ x = resizeBy, y = 0, relative = true }))

hl.bind(cat(super, lclick), hl.dsp.window.drag(), { mouse = true })
hl.bind(cat(super, rclick), hl.dsp.window.resize(), { mouse = true })

hl.bind(cat(super, shift, space), hl.dsp.window.float())
hl.bind(cat(super, "TAB"), hl.dsp.focus({ last = true }))

-- workspaces
hl.bind(cat(super, "1"), hl.dsp.focus { workspace = 1 })
hl.bind(cat(super, "2"), hl.dsp.focus { workspace = 2 })
hl.bind(cat(super, "3"), hl.dsp.focus { workspace = 3 })
hl.bind(cat(super, "4"), hl.dsp.focus { workspace = 4 })
hl.bind(cat(super, "5"), hl.dsp.focus { workspace = 5 })
hl.bind(cat(super, "6"), hl.dsp.focus { workspace = 6 })
hl.bind(cat(super, "7"), hl.dsp.focus { workspace = 7 })
hl.bind(cat(super, "8"), hl.dsp.focus { workspace = 8 })
hl.bind(cat(super, "9"), hl.dsp.focus { workspace = 9 })

hl.bind(cat(shift, super, "1"), hl.dsp.window.move { workspace = 1 })
hl.bind(cat(shift, super, "2"), hl.dsp.window.move { workspace = 2 })
hl.bind(cat(shift, super, "3"), hl.dsp.window.move { workspace = 3 })
hl.bind(cat(shift, super, "4"), hl.dsp.window.move { workspace = 4 })
hl.bind(cat(shift, super, "5"), hl.dsp.window.move { workspace = 5 })
hl.bind(cat(shift, super, "6"), hl.dsp.window.move { workspace = 6 })
hl.bind(cat(shift, super, "7"), hl.dsp.window.move { workspace = 7 })
hl.bind(cat(shift, super, "8"), hl.dsp.window.move { workspace = 8 })
hl.bind(cat(shift, super, "9"), hl.dsp.window.move { workspace = 9 })

-- gaps
local normal_gaps_in = 5
local normal_gaps_out = 10

-- config
hl.config {
  general = {
    col = {
      active_border = "rgba(180, 190, 254, 1)",
      inactive_border = "rgba(180, 190, 254, 0.3)",
    },
    gaps_out = 0,
    gaps_in = 0,
  },
  animations = {
    enabled = false,
  },
  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
  },
  ecosystem = {
    no_donation_nag = true,
    no_update_news = true,
  }
}

-- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/
-- Like i3's smart_no_gaps: hide the border of a lone visible tiled window
-- only when all outer gaps are zero.
local smartNoGapsRule = hl.window_rule({
  name        = "smart-no-gaps",
  match       = { float = false, workspace = "w[tv1]" },
  border_size = 0,
})

local function updateSmartBorders()
  local gaps = hl.get_config("general.gaps_out")
  smartNoGapsRule:set_enabled(
    gaps.top == 0 and gaps.right == 0 and gaps.bottom == 0 and gaps.left == 0
  )
end

updateSmartBorders()

hl.bind(cat(super, "G"), function()
  local gaps = hl.get_config("general.gaps_in")
  local gaps_enabled = gaps.top ~= 0

  hl.config({
    general = {
      gaps_in = gaps_enabled and 0 or normal_gaps_in,
      gaps_out = gaps_enabled and 0 or normal_gaps_out,
    },
  })
  updateSmartBorders()
end)

hl.bind(cat(super, "B"), hl.dsp.exec_cmd("noctalia msg bar-toggle"))
hl.bind(cat(super, ctrl, "q"), hl.dsp.exec_cmd("noctalia msg session lock"))

hl.on("hyprland.start", function()
  hl.exec_cmd("noctalia")
end)
