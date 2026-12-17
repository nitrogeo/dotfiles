-- This is an example Hyprland Lua config file.
-- Refer to the wiki for more information.
-- https://wiki.hypr.land/configuring/

-- Please note not all available settings / options are set here.
-- For a full list, see the wiki

-- You can (and should!!) split this configuration into multiple files
-- Create your files separately and then require them like this:
-- require("myColors")


-- seperate files
require("lua-modules.monitors")
require("lua-modules.animations")
require("lua-modules.keybinds")
require("lua-modules.workspaces")
require("lua-modules.plugins")




---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal    = "kitty"
local fileManager = "dolphin"
-- local menu        = "hyprlauncher"
local menu = "rofi -show drun"


------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/configuring/core/monitors/
-- hl.monitor({
--     output   = "",
--     mode     = "preferred",
--     position = "auto",
--     scale    = "auto",
-- })

-- external monitor config file added btw


-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/configuring/core/autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--
-- hl.on("hyprland.start", function ()
--   hl.exec_cmd(terminal)
--   hl.exec_cmd("nm-applet")
--   hl.exec_cmd("waybar & hyprpaper & firefox")
-- end)




-- setup later man idk !!!!!!!!!!!!!!!
-- require("plugins")

-- chatgpt help btw 12.06.2026:
-- Everything inside this event runs when Hyprland starts.
-- hl.exec_cmd() launches commands asynchronously.

hl.on("hyprland.start", function()

    -------------------------
    -- SYSTEM / ENVIRONMENT --
    -------------------------

    hl.exec_cmd("/usr/lib/pam_kwallet_init")
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")

    -- D-Bus environment
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- KDE / GNOME keyring
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")

    -- Network radio
    hl.exec_cmd("rfkill unblock all")


    -------------------------
    -- DESKTOP APPLICATIONS --
    -------------------------

    -- Wallpaper
    hl.exec_cmd("awww-daemon")

    -- Status bar and notifications
    hl.exec_cmd("waybar")
    hl.exec_cmd("swaync")

    -- Idle management
    hl.exec_cmd("hypridle")

    -- Clipboard history
    hl.exec_cmd("wl-paste --type text --watch cliphist store -max-items 100")
    hl.exec_cmd("wl-paste --type image --watch cliphist store -max-items 100")

    -- Cursor
    hl.exec_cmd("hyprctl setcursor macOS 24")

    -- GTK appearance
    hl.exec_cmd("gsettings set org.gnome.desktop.interface text-scaling-factor 1")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface font-name 'Inter 11'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'macOS'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")

    -- OpenCode service
    hl.exec_cmd("opencode service start")


    -----------------------
    -- UTILITIES -----------
    -------------------------

    -- storage // Mount personal gdrive
    hl.exec_cmd("rclone mount drive-nitrof: /home/nitro/Cloud --vfs-cache-mode full")


    -- Plugin manager
    hl.exec_cmd("hyprpm reload -n")

    -- Window switcher
    hl.exec_cmd("snappy-switcher --daemon")

    -- Wallpaper manager
    -- Only if not using UWSM
    hl.exec_cmd("matuwall --daemon")

    -- activitywatch
    hl.exec_cmd("aw-server")
    hl.exec_cmd("aw-watcher-window")

    -- ie-r color picker
    hl.exec_cmd("ie-r")


    -------------------------
    -- SCRIPTS -------------
    -------------------------

    -- Clock check
    hl.exec_cmd('kitty --single-instance --title "Clock Check" /home/nitro/scripts/clock-check.sh')

    -- School time correction (no-battery laptop)
    hl.exec_cmd("/home/nitro/dotfiles/scripts/scripts/school-time-fix-wrapper.sh")


    -- btop auto-start in window
    hl.exec_cmd('kitty --single-instance --title "btop" btop')

    -- Browser-only autoscroll
    hl.exec_cmd("/home/nitro/.config/hypr/hypr-scripts/autoscroll-browsers.sh")

    -- Hoth status (nebulon only)
    hl.exec_cmd([[sh -c '[ "$(hostname)" = "nebulon" ] && /home/nitro/scripts/hypr/hoth-status']])

end)



-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

-- See https://wiki.hypr.land/configuring/core/environment-variables/

hl.env("HYPRCURSOR_THEME", "macOS")
hl.env("XCURSOR_THEME", "macOS")

hl.env("HYPRCURSOR_SIZE", "24")
hl.env("XCURSOR_SIZE", "24")


hl.env("GDK_SCALE", "1")
hl.env("XDG_MENU_PREFIX", "arch-")
hl.env("GTK_USE_PORTAL", "1")

hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "kde")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")


-----------------------
----- PERMISSIONS -----
-----------------------

-- See https://wiki.hypr.land/configuring/core/advanced-configuration/permissions/
-- Please note permission changes here require a Hyprland restart and are not applied on-the-fly
-- for security reasons

-- hl.config({
--   ecosystem = {
--     enforce_permissions = true,
--   },
-- })

-- hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
-- hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")
-- hl.permission("/usr/(bin|local/bin)/hyprpm", "plugin", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

-- Refer to https://wiki.hypr.land/configuring/core/config-options/
hl.config({
    general = {
        layout = "scrolling",

        gaps_in  = 5,
        -- gaps_out = 20,
        gaps_out = 10,

        border_size = 2,

        -- col = {
        --     active_border   = { colors = {"rgba(33ccffee)", "rgba(00ff99ee)"}, angle = 45 },
        --     inactive_border = "rgba(595959aa)",
        -- },
        col = {
            active_border   = { colors = {"rgba(72a9fcff)", "rgba(cd95f5ff)"}, angle = 45 },
            inactive_border = "rgba(494D64aa)",
        },

        -- Set to true to enable resizing windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/configuring/extra/tearing/ before you turn this on
        allow_tearing = false,
    },

    dwindle = {
        preserve_split = true, -- "You probably want this"
    },
    scrolling = {
        fullscreen_on_one_column = true,
        column_width = 0.8,

        focus_fit_method = 0,
        follow_focus = true,
        follow_min_visible = 0.5,
        explicit_column_widths = "0.5,0.67,0.7,0.8,1.0"

        -- direction = right,
    },

    decoration = {
        -- rounding       = 10,
        -- me og
        -- rounding       = 15,
        -- rounding_power = 2,
        -- saneaspect insp'ed
        rounding       = 20,
        rounding_power = 7,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled      = true,
            -- range        = 4,
            range        = 12,
            -- render_power = 3, // 12.17.2026 1:23a max is 4 ugh
            render_power = 4,
            -- color        = 0xee1a1a1a,
            -- color       = "1a1a1aee",
        },

        blur = {
            enabled   = true,
            size      = 3,
            passes    = 4,
            -- ^^ 3? idk
            popups    = false,
            vibrancy  = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },
})



-- Ref https://wiki.hypr.land/configuring/core/rules/workspace-rules/
-- "Smart gaps" / "No gaps when only"
-- uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({
--     name  = "no-gaps-wtv1",
--     match = { float = false, workspace = "w[tv1]" },
--     border_size = 0,
--     rounding    = 0,
-- })
-- hl.window_rule({
--     name  = "no-gaps-f1",
--     match = { float = false, workspace = "f[1]" },
--     border_size = 0,
--     rounding    = 0,
-- })

-- See https://wiki.hypr.land/configuring/layouts/dwindle-layout/ for more
hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})

-- See https://wiki.hypr.land/configuring/layouts/master-layout/ for more
hl.config({
    master = {
        new_status = "master",
    },
})

-- See https://wiki.hypr.land/configuring/layouts/scrolling-layout/ for more
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,

        -- When moving focus away from a fullscreen window, Hyprland by default focuses the next monitor. To move the tape instead,
        -- like niri, see https://wiki.hypr.land/configuring/layouts/scrolling-layout/#layout-handled-fullscreen
    },
})

----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(

        focus_on_activate = false ,
        -- ??

        cursor {
            inactive_timeout = 7;
        }

    },
})


----------------
---- LAYERS ----
----------------

hl.config({
    layers = {
        allow_new_top_layers_over_existing_fullscreen = true, -- Set to false to make newly mapped top layers render below existing covering fullscreen window
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = -0.2, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
            scroll_factor = 0.17,
        },

        numlock_by_default = true;

        repeat_delay = 350;
        repeat_rate = 30
    },
})


-- gestures

hl.gesture({
    fingers = 4,
    direction = "horizontal",
    action = "workspace",
    scale = 0.2
})
hl.gesture({
    fingers = 3,
    direction = "left",
    action = function()
        hl.dispatch(hl.dsp.layout("move +col"))
    end,
})
hl.gesture({
    fingers = 3,
    direction = "right",
    action = function()
        hl.dispatch(hl.dsp.layout("move -col"))
    end,
})

-- Example per-device config
-- See https://wiki.hypr.land/configuring/core/devices/ for more
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})
hl.device({
    name = "elan0712:00-04f3:30fd-touchpad",
    sensitivity = 0.05,

    disable_while_typing = true;

--   ["input.touchpad.tap_to_click"] = false,

    clickfinger_behavior = false;
})
hl.device({
    name = "logitech-usb-optical-mouse",
    scroll_factor = 1.25,
    sensitivity = 0.81,

    disable_while_typing = true;

--   ["input.touchpad.tap_to_click"] = false,

    clickfinger_behavior = false;
})



---------------------
---- KEYBINDINGS ----
---------------------

-- seperate file btw!!!

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})





-- my windowrules fr

hl.window_rule({
    name = "float-by-default",
    float = true,
    match = { class = ".*" }
})






-- Matuwall: Window Mode
hl.window_rule({
    name = "matuwall-float",
    match = { class = "^com\\.kwimy\\.Matuwall$" },
    float = true,
})

hl.window_rule({
    name = "matuwall-animation",
    match = { class = "^com\\.kwimy\\.Matuwall$" },
    animation = "popin top",
})

hl.window_rule({
    name = "matuwall-rounding",
    match = { class = "^com\\.kwimy\\.Matuwall$" },
    rounding = 15,
})

hl.window_rule({
    name = "matuwall-border",
    match = { class = "^com\\.kwimy\\.Matuwall$" },
    border_size = 0,
})

hl.window_rule({
    name = "matuwall-rounding-power",
    match = { class = "^com\\.kwimy\\.Matuwall$" },
    rounding_power = 2,
})

hl.window_rule({
    name = "matuwall-shadow",
    match = { class = "^com\\.kwimy\\.Matuwall$" },
    no_shadow = true,
})


-- 6.7.2026 - Zen opacity
-- Disabled in original config:
-- hl.window_rule({
--     name = "zen-opacity",
--     match = { class = "^(zen)$" },
--     opacity = "0.9",
-- })


-------------------------
-- APPLICATION SIZING --
-------------------------

-- Dolphin
hl.window_rule({
    name = "dolphin-window",
    match = { class = "^org\\.kde\\.dolphin$" },
    opacity = "0.9",
    size = { 1000, 600 },
})

-- Zed
hl.window_rule({
    name = "zed-opacity",
    match = { class = "^dev\\.zed\\.Zed$" },
    opacity = "0.92",
})

hl.window_rule({
    name = "zed-size",
    match = { class = "^dev\\.zed\\.Zed$" },
    size = { 900, 550 },
})

-- VSCodium
hl.window_rule({
    name = "codium-opacity",
    match = { class = "^codium$" },
    opacity = "0.92",
})

-- Sublime Text
hl.window_rule({
    name = "sublime-size",
    match = { class = "^sublime_text$" },
    size = { 900, 550 },
})

-- GitHub Desktop
hl.window_rule({
    name = "github-desktop-size",
    match = { class = "^GitHub Desktop$" },
    size = { 1075, 650 },
})

-- Spotify
hl.window_rule({
    name = "spotify-size",
    match = { class = "^spotify$" },
    size = { 1000, 650 },
})

-- Open Video Downloader
hl.window_rule({
    name = "open-video-downloader-size",
    match = { class = "^open-video-downloader$" },
    size = { 1000, 650 },
})

-- OpenCode Desktop
hl.window_rule({
    name = "opencode-desktop-size",
    match = { class = "^ai\\.opencode\\.desktop$" },
    size = { 1000, 650 },
})

-- T3 Code
hl.window_rule({
    name = "t3code-size",
    match = { class = "^t3code$" },
    size = { 1000, 650 },
})

-- Fooyin
hl.window_rule({
    name = "fooyin-window",
    match = { class = "^org\\.fooyin\\.fooyin$" },
    opacity = "0.8",
    size = { 1000, 650 },
})

-- Beeper
hl.window_rule({
    name = "beeper-window",
    match = { class = "^Beeper$" },
    opacity = "0.91",
    size = { 850, 600 },
})


-------------------------
-- ADDITIONAL WINDOWS --
-------------------------

-- Discord
hl.window_rule({
    name = "discord-size",
    match = { class = "^discord$" },
    size = { 1000, 600 },
})

-- IntelliJ IDEA
hl.window_rule({
    name = "intellij-size",
    match = { class = "^intellij-idea$" },
    size = { 1000, 600 },
})

-- Espanso
hl.window_rule({
    name = "espanso-size",
    match = { class = "^espanso$" },
    size = { 200, 300 },
})


-------------------------
-- ZEN PICTURE-IN-PICTURE
-------------------------

hl.window_rule({
    name = "zen-pip-handler",

    match = {
        title = "^(Picture-in-Picture)$",
        class = "^zen.*$",
    },

    float = true,
    pin = true,
    size = { 100, 50 },
    no_initial_focus = true,
    suppress_event = "maximize fullscreen",
})


-- Original disabled examples:

-- hl.window_rule({
--     match = { class = "^kitty$", title = "^btop$" },
--     tile = true,
-- })

-- hl.window_rule({
--     match = { class = "^kitty$", title = "^Clock Check$" },
--     tile = true,
-- })

-- hl.window_rule({
--     match = { class = "^espanso$" },
--     no_initial_focus = true,
-- })

-- hl.window_rule({
--     match = { class = "^Signal$" },
--     workspace = "3 silent",
-- })

-- bindel = ,XF86AirplaneMode, exec, /tmp/airplane-notif.sh