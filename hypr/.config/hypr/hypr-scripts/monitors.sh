#!/usr/bin/env bash
# monitors.sh — pick a sane scale per display and stack externals above the laptop.
#
# 12.07.2026 — why this exists:
#   Hyprland's `monitor=` rules cannot branch on a display's resolution, and both
#   Samsung panels report the SAME description ("Samsung Electric Company
#   SAMSUNG", empty serial), so a desc: rule cannot tell the old 768p panel apart
#   from the 4K TV. Scale is therefore chosen here, from the preferred mode.
#
# Layout it enforces:
#   internal panel (eDP-*/LVDS-*)   -> 0x0, scale 1     (the anchor)
#   external, machine has a panel   -> auto-center-up above the panel
#   external, desktop (no panel)    -> first at 0x0, the rest auto (to the right)
# Scale:
#   internal                        -> 1.0
#   external                        -> 1.6 when the preferred mode is 1080p or
#                                      taller, else 1.0
#                                      (old 1360x768 panel -> 1.0,
#                                       new 4K TV -> 1.6)
#
# Why auto-* positions: they are computed from the mode and scale that actually
# get applied, so the screens always share an edge. A hardcoded y only touches
# for one specific mode+scale — that is what left the pointer stuck below the
# TV after its scale was changed from 0.6667 to 1.6.
#
# Usage:
#   monitors.sh            apply once
#   monitors.sh --listen   apply, then re-apply on hotplug / config reload
#   monitors.sh --print    print the commands instead of running them
#
# Force a scale for one output (rare): edit SCALE_OVERRIDES below.

set -uo pipefail

# "<output>=<scale>" pairs, space separated. Empty = use the rule above.
SCALE_OVERRIDES=""

if [ -z "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
    echo "monitors.sh: HYPRLAND_INSTANCE_SIGNATURE is not set (not inside Hyprland)" >&2
    exit 1
fi

PRINT=0
LISTEN=0
case "${1:-}" in
    --print) PRINT=1 ;;
    --listen) LISTEN=1 ;;
    "") ;;
    *) echo "usage: monitors.sh [--listen|--print]" >&2; exit 2 ;;
esac

run() {
    if [ "$PRINT" -eq 1 ]; then
        echo "hyprctl keyword monitor \"$1\""
    else
        hyprctl keyword monitor "$1" >/dev/null
    fi
}

override_for() {
    local pair
    for pair in $SCALE_OVERRIDES; do
        [ "${pair%%=*}" = "$1" ] && { echo "${pair#*=}"; return; }
    done
}

apply() {
    local json panel first_external=1 name mode height scale pos

    json=$(hyprctl -j monitors) || return 1

    panel=$(jq -r '.[] | select(.disabled == false)
                   | select(.name | test("^(eDP|LVDS)-"))
                   | .name' <<<"$json" | head -n1)

    if [ -n "$panel" ]; then
        run "$panel,preferred,0x0,1"
    fi

    # One line per active external: name <TAB> preferred height
    while IFS=$'\t' read -r name height; do
        [ -z "$name" ] && continue

        scale=$(override_for "$name")
        if [ -z "$scale" ]; then
            if [ "$height" -ge 1080 ] 2>/dev/null; then scale=1.6; else scale=1; fi
        fi

        if [ -n "$panel" ]; then
            pos=auto-center-up
        elif [ "$first_external" -eq 1 ]; then
            pos=0x0          # desktop: no panel to hang above
            first_external=0
        else
            pos=auto
        fi

        run "$name,preferred,$pos,$scale"
    done < <(jq -r '.[] | select(.disabled == false)
                    | select((.name | test("^(eDP|LVDS)-")) | not)
                    | [ .name,
                        ((.availableModes[0] // "")
                         | capture("x(?<h>[0-9]+)@").h // empty) ] | @tsv' <<<"$json")
}

apply

if [ "$LISTEN" -eq 1 ]; then
    sock="${XDG_RUNTIME_DIR}/hypr/${HYPRLAND_INSTANCE_SIGNATURE}/.socket2.sock"
    last=0
    while true; do
        socat -U - "UNIX-CONNECT:${sock}" 2>/dev/null |
        while IFS= read -r event; do
            case "$event" in
                monitoradded*|monitorremoved*|configreloaded*)
                    now=${EPOCHSECONDS:-$(date +%s)}
                    [ "$now" -le "$last" ] && continue   # debounce bursts
                    last=$now
                    sleep 0.5                             # let Hyprland settle
                    apply
                    ;;
            esac
        done
        sleep 2   # socat died (Hyprland restart); retry
    done
fi
