-- Occultation · the gold line is a little above the centre of the frame.
local aperture = {
  colors = {
    "rgba(ff783bff)", "rgba(ff783bff)", "rgba(ecb355ff)", "rgba(fff7deff)",
    "rgba(ffda86ff)", "rgba(ff783bff)", "rgba(ff783bff)", "rgba(fc6f79ff)",
  },
  angle = 82,
}
local closed = "rgba(845464cf)"

hl.config({
  general = {
    col = { active_border = aperture, inactive_border = closed },
    border_size = 3,
    gaps_in = 7,
    gaps_out = 13,
  },
  group = {
    col = {
      border_active = aperture,
      border_inactive = closed,
      border_locked_active = "rgb(ffda86)",
      border_locked_inactive = closed,
    },
  },
  decoration = {
    rounding = 4,
    rounding_power = 2,
    blur = {
      enabled = true,
      size = 7,
      passes = 2,
      noise = 0.013,
      contrast = 0.96,
      brightness = 0.85,
      vibrancy = 0.10,
      ignore_opacity = true,
    },
    shadow = {
      enabled = true,
      color = "rgba(160a17c9)",
      range = 22,
      render_power = 3,
      offset = "3 5",
    },
  },
})

-- A short throw and a long, quiet stop.
hl.curve("occultationIris", { type = "bezier", points = { { 0.21, 0.86 }, { 0.29, 1 } } })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3.6, bezier = "occultationIris", style = "popin 96%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 2.5, bezier = "occultationIris", style = "popin 97%" })
hl.animation({ leaf = "border", enabled = true, speed = 3.3, bezier = "occultationIris" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 3.9, bezier = "occultationIris", style = "slide" })

hl.layer_rule({
  name = "occultation-shell-blur",
  match = { namespace = "^omarchy-(bar|menu|image-selector|emojis|clipboard|keyboard-panel|notifications|osd|polkit|reminders|network-qr|network-speedtest|disk-speedtest|speed-test)$" },
  blur = true,
  blur_popups = true,
  ignore_alpha = 0.18,
})
