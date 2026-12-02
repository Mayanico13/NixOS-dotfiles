local mod = "SUPER"

hl.config({
  general = {
    gaps_in = 8,
    gaps_out = 8,
    border_size = 2,
  },

  decoration = {
    rounding = 10,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    fullscreen_opacity = 1.0,
    blur = {
      enabled = true,
      contrast = 1.17,
      passes = 4,
      size = 8,
      vibrancy = 0.25,
      variant = "frost",
      xray = false,
    },
    shadow = {
      color = "rgb(11111B)",
      color_inactive = "rgba(11111B00)",
    },
  },

  render = {
    cm_auto_hdr = false,
  },

  dwindle = {
    preserve_split = true,
  },

  group = {
    col = {
      border_active = "rgba(b4befeff)",
      border_inactive = "rgba(45475aff)",
    },
    groupbar = {
      font_size = 12,
      render_titles = false,
    },
  },

  input = {
    kb_layout = "us",
    accel_profile = "flat",
  },

  misc = {
    disable_autoreload = true,
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    enable_anr_dialog = false,
    force_default_wallpaper = 0,
    key_press_enables_dpms = true,
    mouse_move_enables_dpms = true,
  },
})

-- Monitor
hl.monitor({
    output = "DP-1",
    mode = "1920x1080@144",
    position = 0x0,
    scale = 1,
})

-- Animations
hl.curve("wind", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("winIn", { type = "bezier", points = { { 0.1, 1.1 }, { 0.1, 1.1 } } })
hl.curve("winOut", { type = "bezier", points = { { 0.3, -0.3 }, { 0, 1 } } })
hl.curve("liner", { type = "bezier", points = { { 1, 1 }, { 1, 1 } } })
hl.curve("easeOut", { type = "bezier", points = { { 0.16, 1 }, { 0.3, 1 } } })

hl.animation({ leaf = "windowsIn", enabled = true, speed = 6, bezier = "winIn", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 5, bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 5, bezier = "wind", style = "slide" })
hl.animation({ leaf = "border", enabled = true, speed = 1, bezier = "liner" })
hl.animation({ leaf = "fade", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5, bezier = "easeOut" })

-- Apps
hl.bind(mod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + R", hl.dsp.exec_cmd("rofi -show drun"))
hl.bind(mod .. " + F", hl.dsp.exec_cmd("zen"))
hl.bind(mod .. " + L", hl.dsp.exec_cmd("wlogout"))

-- Windows
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod .. " + P", hl.dsp.window.pseudo())
hl.bind(mod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Workspaces
for i = 1, 10 do
  local key = i % 10
  hl.bind(
    mod .. " + " .. key, 
    hl.dsp.focus({ workspace = i })
  )
  hl.bind(
    mod .. " + SHIFT + " .. key,
    hl.dsp.window.move({ workspace = i })
  )
end
hl.bind(mod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Autostart (maybe it's not the best to do it here)
hl.on("hyprland.start", function()
    hl.exec_cmd("awww-daemon")
    hl.exec_cmd("awww img /home/nico/.wallpapers/wallpaper.jpg")
    hl.exec_cmd("waybar & lxqt-policykit-agent") 
end)
