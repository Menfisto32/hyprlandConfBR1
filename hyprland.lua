-- =====================================================================
-- hyprland.lua  -  prevedeno iz tvojih .conf fajlova (Hyprland 0.57)
-- =====================================================================

local mainMod = "SUPER"

----------------
---- MONITORI ---
----------------
-- U monitor.conf je DP-1 bio naveden dvaput; u hyprlang-u pobjeđuje zadnji
-- red (3440x1440@100), pa je ovdje to preuzeto. Ako ti je potreban 2560x1440@75,
-- samo promijeni "mode".
hl.monitor({ output = "DP-1",  mode = "3440x1440@100", position = "0x0",    scale = 1 })
hl.monitor({ output = "eDP-1", mode = "1920x1080@60",  position = "0x1440", scale = 1 })

-----------------------------
---- ENVIRONMENT VARIJABLE ---
-----------------------------
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("GDK_SCALE", "1")

---------------------
---- AUTOSTART ------
---------------------
hl.on("hyprland.start", function()
    hl.exec_cmd("~/.config/hypr/scripts/xdg.sh")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("dunst")
    hl.exec_cmd("swayosd-server")
    hl.exec_cmd("~/.config/hypr/scripts/gtk.sh")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("wl-paste --watch cliphist store")
    hl.exec_cmd("~/.config/waybar/launch.sh")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("xrdb ~/.Xresources")
    hl.exec_cmd("hyprctl setcursor Qogir-Dark 24")

    -- Pozadine: u originalu su se pokretali i hyprpaper (autostart.conf)
    -- i awww (custom.conf). Zadržano kao prije; vidi napomenu u odgovoru.
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("awww init")
    hl.exec_cmd([==[sleep 1 && awww img "/home/misakimai/Pictures/pozadine/img/711 lighthouse.jpg"]==])
end)

-------------------------
---- LOOK AND FEEL ------
-------------------------
hl.config({
    general = {
        gaps_in     = 6,
        gaps_out    = 12,
        border_size = 0,
        layout      = "dwindle",
    },

    decoration = {
        rounding           = 10,
        active_opacity     = 1.0,
        inactive_opacity   = 1.0,
        fullscreen_opacity = 1.0,
        blur = {
            enabled            = false,
            size               = 6,
            passes             = 2,
            new_optimizations  = true,
            ignore_opacity     = true,
            xray               = true,
        },
    },

    animations = {
        enabled = true,
    },

    misc = {
        disable_hyprland_logo        = true,
        disable_splash_rendering     = true,
        allow_session_lock_restore   = true,
    },

    input = {
        kb_layout    = "us,rs,rs",
        kb_variant   = ",,latin",
        kb_model     = "",
        kb_options   = "grp:win_space_toggle",
        numlock_by_default = true,
        mouse_refocus      = false,
        follow_mouse       = 1,
        natural_scroll     = true,
        sensitivity        = 0,
        touchpad = {
            natural_scroll = true,
        },
    },
})

-- Animacije (iz animation.conf)
hl.curve("myBezier", { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.05} } })

hl.animation({ leaf = "windows",    enabled = true, speed = 7,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",      enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8,  bezier = "default" })
hl.animation({ leaf = "fade",        enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 6,  bezier = "default" })

-----------------------
---- PREČICE ----------
-----------------------

-- Aplikacije
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd("thunar"))
hl.bind(mainMod .. " + C",      hl.dsp.exec_cmd("code"))

-- Prozori
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + T", hl.dsp.window.float({ action = "toggle" }))

-- Fokus (vim tipke)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Miš: pomjeranje i mijenjanje veličine
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Mijenjanje veličine tastaturom
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.resize({ x =  100, y =    0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.resize({ x = -100, y =    0, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.resize({ x =    0, y = -100, relative = true }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.resize({ x =    0, y =  100, relative = true }), { repeating = true })

-- Grupe prozora. U originalu je SUPER+G bio vezan i za togglegroup i za
-- wallpaper-picker (oba bi se izvršila odjednom), pa je grupa prebačena na SUPER+SHIFT+G.
hl.bind(mainMod .. " + SHIFT + G", hl.dsp.group.toggle())

-- Pseudotiling (zamjena za staru opciju dwindle:pseudotile)
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.window.pseudo())

-- Pozadine
hl.bind(mainMod .. " + A",         hl.dsp.exec_cmd("/home/misakimai/wallpaper-menu.sh"))
hl.bind(mainMod .. " + W",         hl.dsp.exec_cmd("~/.config/hypr/scripts/wallpaper.sh"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/wallpaper.sh random"))
hl.bind(mainMod .. " + S",         hl.dsp.exec_cmd("~/.config/hypr/scripts/random_wall.sh"))
hl.bind(mainMod .. " + G",         hl.dsp.exec_cmd("~/.config/hypr/wallpaper-picker.sh"))
hl.bind(mainMod .. " + I",         hl.dsp.exec_cmd([==[find ~/Pictures/pozadine -type f | shuf -n 1 | xargs -I {} awww img "{}"]==]))

-- Screenshot
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("~/.config/hypr/scripts/screenshot.sh"))
hl.bind("Print", hl.dsp.exec_cmd(
    [==[mkdir -p ~/Pictures/Screenshots && F=~/Pictures/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png && grim "$F" && wl-copy < "$F"]==]))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd(
    [==[mkdir -p ~/Pictures/Screenshots && TIMESTAMP=$(date +'%Y-%m-%d_%H-%M-%S') && FILENAME="$HOME/Pictures/Screenshots/${TIMESTAMP}.png" && grim -g "$(slurp)" "$FILENAME" && wl-copy < "$FILENAME" && notify-send "Screenshot sačuvan" "Slikano: ${TIMESTAMP}.png" -i "$FILENAME" -a "Hyprland"]==]))

-- Ostalo
hl.bind(mainMod .. " + X",          hl.dsp.exec_cmd("wlogout"))
hl.bind(mainMod .. " + D",          hl.dsp.exec_cmd("wofi --show drun"))
hl.bind(mainMod .. " + CTRL + A",   hl.dsp.exec_cmd("rofi -show drun -replace -i -theme ~/.config/rofi/launchers/type-1/style-6.rasi"))
hl.bind(mainMod .. " + CTRL + H",   hl.dsp.exec_cmd("~/.config/hypr/scripts/keybindings.sh"))
hl.bind(mainMod .. " + SHIFT + B",  hl.dsp.exec_cmd("~/.config/waybar/launch.sh"))
hl.bind(mainMod .. " + B",          hl.dsp.exec_cmd("pkill waybar && waybar"))
hl.bind(mainMod .. " + SHIFT + R",  hl.dsp.exec_cmd("~/.config/hypr/scripts/loadconfig.sh"))
hl.bind(mainMod .. " + CTRL + C",   hl.dsp.exec_cmd("~/.config/scripts/cliphist.sh"))

-- Radni prostori
for i = 1, 10 do
    local key = i % 10 -- 10 se mapira na tipku 0
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + down", hl.dsp.focus({ workspace = "empty" }))

-- Fn tipke
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("swayosd-client --brightness raise"),                         { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness lower"),                         { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume raise"),        { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume lower"),        { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"),      { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("swayosd-client --input-volume mute-toggle"),   { locked = true })
hl.bind("XF86AudioPlay",         hl.dsp.exec_cmd("playerctl play-pause"),                            { locked = true })
hl.bind("XF86AudioPause",        hl.dsp.exec_cmd("playerctl pause"),                                 { locked = true })
hl.bind("XF86AudioNext",         hl.dsp.exec_cmd("playerctl next"),                                  { locked = true })
hl.bind("XF86AudioPrev",         hl.dsp.exec_cmd("playerctl previous"),                              { locked = true })
hl.bind("XF86Calculator",        hl.dsp.exec_cmd("qalculate-gtk"))
hl.bind("XF86ScreenSaver", hl.dsp.exec_cmd("hyprlock"))       -- ako javi "Unknown key", obriši ovu liniju
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -q s +10%"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -q s 10%-"),                  { locked = true, repeating = true })
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"), { locked = true, repeating = true })
