#!/usr/bin/env lua

local address = arg[1]
local button = tonumber(arg[2])

if not address or not button then
    os.exit(1)
end

local function dispatch(expression)
    os.execute("hyprctl dispatch '" .. expression .. "'")
end

if button == 1 then
    -- Left click: focus window
    os.execute("hyprctl keyword cursor:no_warps true")
    dispatch('hl.dsp.focus({ window = "address:' .. address .. '" })')

elseif button == 2 then
    -- Middle click: close window
    dispatch('hl.dsp.window.close("address:' .. address .. '")')
end
