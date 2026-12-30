-- Variables (Hyprdots style)
local mainMod     = "SUPER"
local term        = "kitty"
local editor      = "nvim"
local browser     = "firefox"
local fileManager = "luciole"

-- Environment Variables
local env_vars = {
    XDG_CURRENT_DESKTOP            = "Hyprland",
    XDG_SESSION_DESKTOP            = "Hyprland",
    XDG_SESSION_TYPE               = "wayland",
    GDK_BACKEND                    = "wayland,x11,*",
    NIXOS_OZONE_WL                 = "1",
    ELECTRON_OZONE_PLATFORM_HINT   = "wayland",
    MOZ_ENABLE_WAYLAND             = "1",
    OZONE_PLATFORM                 = "wayland",
    EGL_PLATFORM                   = "wayland",
    CLUTTER_BACKEND                = "wayland",
    SDL_VIDEODRIVER                = "wayland",
    QT_QPA_PLATFORM                = "wayland;xcb",
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1",
    QT_QPA_PLATFORMTHEME           = "qt6ct",
    QT_AUTO_SCREEN_SCALE_FACTOR    = "1",
    QT_ENABLE_HIGHDPI_SCALING      = "1",
    NIXPKGS_ALLOW_UNFREE           = "1",
}

for k, v in pairs(env_vars) do
    hl.env(k, v)
end

-- Autostart
hl.on("hyprland.start", function()
    hl.exec_cmd("hypridle")
    hl.exec_cmd("rm -f '$XDG_CACHE_HOME/cliphist/db'")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-- Core Settings
hl.config({
    input = {
        repeat_delay = 275,
        repeat_rate = 35,
        numlock_by_default = true,
        follow_mouse = 1,
        sensitivity = 0,
        force_no_accel = true,
        touchpad = { natural_scroll = false },
        tablet = { output = "current" },
    },
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        resize_on_border = true,
        layout = "dwindle",
    },
    decoration = {
        rounding = 20,
        dim_special = 0.3,
        shadow = { enabled = false },
        blur = {
            enabled = true,
            special = true,
            size = 6,
            passes = 2,
            new_optimizations = true,
            ignore_opacity = true,
            xray = false,
        },
    },
    render = {
        direct_scanout = 0,
    },
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },
    misc = {
        disable_hyprland_logo = true,
        mouse_move_focuses_monitor = true,
        swallow_regex = "^(Alacritty|kitty)$",
        enable_swallow = true,
        vrr = 2,
    },
    xwayland = { force_zero_scaling = false },
    dwindle = { preserve_split = true },
    master = { new_status = "master", new_on_top = true, mfact = 0.5 },
    binds = { workspace_back_and_forth = 0 },
})

-- Gestures & Animations
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

hl.curve("md3_decel",    { type = "bezier", points = { {0.05, 0.7}, {0.1, 1} } })
hl.curve("easeOutExpo",  { type = "bezier", points = { {0.16, 1},   {0.3, 1} } })
hl.curve("fluent_decel", { type = "bezier", points = { {0.1, 1},    {0, 1}   } })

hl.animation({ leaf = "windows",          enabled = true, speed = 3,   bezier = "md3_decel",   style = "popin 60%" })
hl.animation({ leaf = "border",           enabled = true, speed = 10,  bezier = "default" })
hl.animation({ leaf = "fade",             enabled = true, speed = 2.5, bezier = "md3_decel" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 3.5, bezier = "easeOutExpo", style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3,   bezier = "md3_decel",   style = "slidefade" })

-- ============================================================================
-- KEYBINDS (Hyprdots-inspired layout)
-- ============================================================================

-- Applications & Shell (Noctalia)
hl.bind(mainMod .. " + RETURN",    hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + T",         hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + E",         hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + B",         hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C",         hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + A",         hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))
hl.bind(mainMod .. " + V",         hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))
hl.bind(mainMod .. " + N",         hl.dsp.exec_cmd("noctalia msg panel-toggle notifications"))
hl.bind(mainMod .. " + L",         hl.dsp.exec_cmd("noctalia msg session lock || hyprlock"))
hl.bind(mainMod .. " + backspace", hl.dsp.exec_cmd("noctalia msg panel-toggle session"))
hl.bind(mainMod .. " + delete",    hl.dsp.exec_cmd("hyprshutdown"))

-- Screenshots & Utilities
hl.bind(mainMod .. " + P",         hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | swappy -f -"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a"))

-- Window Management
hl.bind(mainMod .. " + Q",         hl.dsp.window.close())
hl.bind("ALT + F4",                hl.dsp.window.kill())
hl.bind(mainMod .. " + W",         hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F",         hl.dsp.window.fullscreen())
hl.bind("ALT + return",            hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + G",         hl.dsp.group.toggle())
hl.bind(mainMod .. " + Tab",       hl.dsp.window.cycle_next())
hl.bind(mainMod .. " + Tab",       hl.dsp.exec_cmd("hyprctl dispatch bringactivetotop"))

-- Focus & Move Windows (Arrows + Vim HJKL)
local dirs = {
    left = "l", right = "r", up = "u", down = "d",
    h = "l",    l = "r",     k = "u",  j = "d"
}
for key, dir in pairs(dirs) do
    hl.bind(mainMod .. " + " .. key,                  hl.dsp.focus({ direction = dir }))
    hl.bind(mainMod .. " + SHIFT + CTRL + " .. key,   hl.dsp.window.move({ direction = dir }))
end

-- Resize Windows (Arrows + Vim HJKL)
local resizes = {
    right = { 30, 0 }, left = { -30, 0 }, up = { 0, -30 }, down = { 0, 30 },
    l     = { 30, 0 }, h    = { -30, 0 }, k  = { 0, -30 }, j    = { 0, 30 }
}
for key, delta in pairs(resizes) do
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.resize({ x = delta[1], y = delta[2] }), { repeating = true })
end

-- Column Layout Navigation
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("hyprctl dispatch layoutmsg move +col"))
hl.bind(mainMod .. " + comma",  hl.dsp.exec_cmd("hyprctl dispatch layoutmsg move -col"))

-- Workspaces (1-10)
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key,          hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,  hl.dsp.window.move({ workspace = i }))
    hl.bind(mainMod .. " + CTRL + " .. key,   hl.dsp.window.move({ workspace = i, follow = false }))
end

-- Relative & Special Workspaces
hl.bind(mainMod .. " + CTRL + right",       hl.dsp.focus({ workspace = "r+1" }))
hl.bind(mainMod .. " + CTRL + left",        hl.dsp.focus({ workspace = "r-1" }))
hl.bind(mainMod .. " + CTRL + down",        hl.dsp.focus({ workspace = "empty" }))
hl.bind(mainMod .. " + CTRL + ALT + right", hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(mainMod .. " + CTRL + ALT + left",  hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(mainMod .. " + S",                  hl.dsp.workspace.toggle_special("special"))
hl.bind(mainMod .. " + CTRL + S",           hl.dsp.window.move({ workspace = "special", follow = false }))
hl.bind(mainMod .. " + ALT + S",            hl.dsp.window.move({ workspace = "special", follow = false }))

-- Mouse Binds
hl.bind(mainMod .. " + mouse:272",            hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273",            hl.dsp.window.resize(), { mouse = true })
hl.bind(mainMod .. " + mouse_down",           hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",             hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:276",            hl.dsp.focus({ workspace = "5" }))
hl.bind(mainMod .. " + mouse:275",            hl.dsp.focus({ workspace = "6" }))
hl.bind(mainMod .. " + ALT + mouse:275",      hl.dsp.focus({ workspace = "7" }))
hl.bind(mainMod .. " + SHIFT + mouse:276",    hl.dsp.window.move({ workspace = "5" }))
hl.bind(mainMod .. " + SHIFT + mouse:275",    hl.dsp.window.move({ workspace = "6" }))
hl.bind(mainMod .. " + SHIFT + ALT + mouse:275", hl.dsp.window.move({ workspace = "7" }))
hl.bind(mainMod .. " + CTRL + mouse:276",     hl.dsp.window.move({ workspace = "5", follow = false }))
hl.bind(mainMod .. " + CTRL + mouse:275",     hl.dsp.window.move({ workspace = "6", follow = false }))
hl.bind(mainMod .. " + CTRL + ALT + mouse:275", hl.dsp.window.move({ workspace = "7", follow = false }))

-- Hardware Media, Brightness & Power Keys
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 2%-"), { repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +2%"), { repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("pamixer -d 2"),          { repeating = true })
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("pamixer -i 2"),          { repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("pamixer -t"))
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("pamixer --default-source -t"))
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPause",        hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("xf86AudioNext",         hl.dsp.exec_cmd("playerctl next"))
hl.bind("xf86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"))
hl.bind("xf86Sleep",             hl.dsp.exec_cmd("systemctl suspend"))

-- Layer Rules
hl.layer_rule({
  name = "noctalia-blur",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})

pcall(require, "display-manager")
