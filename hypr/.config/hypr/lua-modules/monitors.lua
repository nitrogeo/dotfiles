-- Unused by the running Hyprland (hyprland.conf is what loads), but kept in
-- sync with monitors.conf so it isn't a stale trap: 12.07.2026.
-- The real per-display scale lives in hypr-scripts/monitors.sh — see
-- monitors.conf for why a rule can't express it.

hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "0x0",
    scale = 1.0,
    -- transform = 1 -- Use 1 for 90 degrees, or 3 for 270 degrees
})

hl.monitor({
    output = "HDMI-A-1",
    mode = "preferred",
    position = "auto-center-right",
    scale = 1.0
})

hl.monitor({
    output = "DP-1",
    mode = "preferred",
    position = "auto-center-up",
    scale = 1.0
})

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1.0
})

hl.config({
    xwayland = {
        force_zero_scaling = true,
    },
})
