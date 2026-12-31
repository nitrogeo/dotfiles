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

    -- blip // 12.30.2026
    hl.exec_cmd("blip --background")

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


