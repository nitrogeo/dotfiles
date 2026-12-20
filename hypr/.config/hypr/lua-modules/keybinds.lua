-- 12.17.2026 2:26a - done by grok bc i need ts asap bro



---------------------------------
---- MY PROGRAMS + variables ----
---------------------------------

-- manually re=-added these bc grok a chud lol

-- Set programs that you use
local terminal    = "kitty --single-instance"
local fileManager = "dolphin"
-- local menu        = "hyprlauncher"
local rofiTheme = "~/.config/rofi/launchers/type-1/style-1-catppuccin.rasi"
local menu = "rofi -show drun -theme " .. rofiTheme


-- ############### variables ###############
-- See https://wiki.hypr.land/Configuring/Keywords/
local mainMod = "SUPER" -- Sets "Windows" key as main modifier







-- ############### window management ###############

-- Example binds, see https://wiki.hypr.land/Configuring/Binds/ for more
-- hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(terminal))
-- hl.bind(mainMod .. " + C", hl.dsp.window.close())
hl.bind(mainMod .. " + W", hl.dsp.window.close())
-- hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.close())

-- hl.bind(mainMod .. " + M", hl.dsp.exec_cmd('command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch exit'))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd('echo -e "No\\nYes" | rofi -dmenu -p "Quit Hyprland?" -i | grep -q "^Yes$" && hyprctl dispatch exit'))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))

-- 5.8.2026 - shut down command
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd('echo -e "No\\nYes" | rofi -dmenu -p "Shut down?" -i | grep -q "^Yes$" && poweroff'))
-- 5.8.2026 - reboot command
hl.bind(mainMod .. " + SHIFT + CTRL + M", hl.dsp.exec_cmd('echo -e "No\\nYes" | rofi -dmenu -p "Reboot?" -i | grep -q "^Yes$" && reboot'))


-- toggle floating / tiled window status
-- hl.bind(mainMod .. " + V", hl.dsp.window.float())
hl.bind(mainMod .. " + F", hl.dsp.window.float())

-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd(menu))

-- hl.bind(mainMod .. " + P", hl.dsp.window.pseudo()) -- dwindle
hl.bind(mainMod .. " + H", hl.dsp.window.pseudo()) -- dwindle
-- hl.bind(mainMod .. " + G", hl.dsp.layout("togglesplit")) -- dwindle

-- ##############################

-- Move window focus
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "d" }))

-- CUSTOM - Move window within the current workspace
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "d" }))

-- ##############################

-- Switch workspaces with mainMod + [0-9]
hl.bind(mainMod .. " + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind(mainMod .. " + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind(mainMod .. " + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind(mainMod .. " + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind(mainMod .. " + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind(mainMod .. " + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind(mainMod .. " + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + CTRL + 1", hl.dsp.focus({ workspace = 11 }))
hl.bind(mainMod .. " + CTRL + 2", hl.dsp.focus({ workspace = 12 }))
hl.bind(mainMod .. " + CTRL + 3", hl.dsp.focus({ workspace = 13 }))
hl.bind(mainMod .. " + CTRL + 4", hl.dsp.focus({ workspace = 14 }))
hl.bind(mainMod .. " + CTRL + 5", hl.dsp.focus({ workspace = 15 }))
hl.bind(mainMod .. " + CTRL + 6", hl.dsp.focus({ workspace = 16 }))
hl.bind(mainMod .. " + CTRL + 7", hl.dsp.focus({ workspace = 17 }))
hl.bind(mainMod .. " + CTRL + 8", hl.dsp.focus({ workspace = 18 }))
hl.bind(mainMod .. " + CTRL + 9", hl.dsp.focus({ workspace = 19 }))
hl.bind(mainMod .. " + CTRL + 0", hl.dsp.focus({ workspace = 20 }))

-- Move active window to a workspace with mainMod + SHIFT + [0-9]
hl.bind(mainMod .. " + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.bind(mainMod .. " + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.bind(mainMod .. " + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.bind(mainMod .. " + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.bind(mainMod .. " + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.bind(mainMod .. " + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.bind(mainMod .. " + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.bind(mainMod .. " + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.bind(mainMod .. " + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 1", hl.dsp.window.move({ workspace = 11 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 2", hl.dsp.window.move({ workspace = 12 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 3", hl.dsp.window.move({ workspace = 13 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 4", hl.dsp.window.move({ workspace = 14 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 5", hl.dsp.window.move({ workspace = 15 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 6", hl.dsp.window.move({ workspace = 16 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 7", hl.dsp.window.move({ workspace = 17 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 8", hl.dsp.window.move({ workspace = 18 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 9", hl.dsp.window.move({ workspace = 19 }))
hl.bind(mainMod .. " + SHIFT + CTRL + 0", hl.dsp.window.move({ workspace = 20 }))

-- ##############################

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.window.move({ workspace = "special:magic" }))
-- SUPER + D - "MINIMIZE" all windows - not rlly ha
hl.bind(mainMod .. " + D", hl.dsp.focus({ workspace = 21 }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.focus({ workspace = 1 }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })













-- ############### multimedia (OEM function) keys ###############

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { repeating = true, locked = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { repeating = true, locked = true })



-- Alt + Brightness Keys for External Monitor
-- hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("ddcutil setvcp 10 + 10"), { repeating = true, locked = true })
-- hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("ddcutil setvcp 10 - 10"), { repeating = true, locked = true })
-- added bus 7.30.2026 - 12:23a - /dev/i2c-4
hl.bind("ALT + up", hl.dsp.exec_cmd("ddcutil --bus 4 setvcp 10 + 10"), { repeating = true, locked = true })
hl.bind("ALT + down", hl.dsp.exec_cmd("ddcutil --bus 4 setvcp 10 - 10"), { repeating = true, locked = true })


-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })















-- ###################### SCREENSHOT shortcuts ############################################

-- Screenshot a region
--hl.bind("ALT + SHIFT + s", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
-- Screenshot full screen
--hl.bind("ALT + Print", hl.dsp.exec_cmd("grim - | wl-copy"))

-- ###############################

-- Variables
-- local ss_dir = "~/Pictures/Screenshots/hypr-screenshots"
-- local ss_name = "$(date +'%Y-%m-%d_%H-%M-%S').png"
-- local notify = 'notify-send "Screenshot Captured" "Saved to ~/Pictures/Screenshots/hypr-screenshots" -i camera-photo'

-- Alt + Shift + S: Snip with box
-- hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd('grim -g "$(slurp)" $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify'))

-- Ctrl + Print: Focused Window (Current Window)
-- hl.bind("CONTROL + Print", hl.dsp.exec_cmd('grim -g "$(hyprctl activewindow -j | jq -r \'"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])"\')" $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify'))

-- Shift + Print: Both monitors
-- hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grim $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify"))

-- Alt + Print: Current monitor
-- hl.bind("ALT + Print", hl.dsp.exec_cmd('grim -o $(hyprctl monitors -j | jq -r \'.[] | select(.focused) | .name\') $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify'))


--- SCREENSHOTS (GRIMBLAST) ---

-- New, Stable Screenshot Logic (Requires: still, grim, slurp, wl-clipboard)
-- Variables
local ss_dir = "~/Pictures/Screenshots/hypr-screenshots"
-- Formats as: Screenshot_20260207_085627.png
local ss_name = "Screenshot_$(date +'%Y%m%d_%H%M%S').png"
local notify = 'notify-send "Screenshot Captured" "Saved and copied to clipboard" -i camera-photo'
local notify_snip = 'notify-send "Snip Captured" "Saved and copied to clipboard" -i camera-photo'
local notify_window = 'notify-send "Window Captured" "Saved and copied to clipboard" -i camera-photo'
local notify_allmon = 'notify-send "All Monitors Captured" "Saved and copied to clipboard" -i camera-photo'
local notify_curmon = 'notify-send "Current Monitor Captured" "Saved and copied to clipboard" -i camera-photo'

-- 8.26.2026
local hyprnotify = 'hyprctl notify -1 825 "rgb(6aea75)" "screenshot saved!                                                                                                                                       "'

-- Explicitly kill hyprpicker to unfreeze screen (prevents stuck freeze)
-- local unfreeze = "pkill hyprpicker"
-- local unfreeze = "pkill -9 hyprpicker || pkill -9 slurp || pkill -9 still"
-- from "big pickle" in opencode
local unfreeze = 'rm -f ${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/grimblast.lock || pkill -9 hyprpicker || pkill -9 slurp || pkill -9 still'


-- NEW ?????????????????????
-- Alt + Shift + S: Snip with box (Uses 'still' to freeze safely)
-- hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd('still -- grim -g "$(slurp)" $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify'))
-- Note: Wrap the command in quotes so 'still' executes the whole chain correctly
-- Wrapping the command in 'sh -c "..."' fixes the Sublime highlighting and ensures logic works
-- hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd('still -c grim -g "$(slurp)" - | wl-copy && wl-paste > $ss_file && notify-send "Screenshot" "Saved to $ss_dir"'))

-- Ctrl + Print: Focused Window (No freeze needed)
--3 hl.bind("CONTROL + Print", hl.dsp.exec_cmd('grim -g "$(hyprctl activewindow -j | jq -r \'"\\(.at[0]),\\(.at[1]) \\(.size[0])x\\(.size[1])"\')" $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify'))

-- Shift + Print: All monitors (No freeze needed)
-- hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grim $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify"))

-- Alt + Print: Current monitor only (No freeze needed)
-- hl.bind("ALT + Print", hl.dsp.exec_cmd('grim -o $(hyprctl monitors -j | jq -r \'.[] | select(.focused) | .name\') $ss_dir/$ss_name && wl-copy < $ss_dir/$ss_name && $notify'))



-- OLD (but working)
-- Alt + Shift + S: Snip with box (Freezes screen)
-- hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd("grimblast --freeze copysave area $ss_dir/$ss_name && $notify"))
hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd("grimblast --freeze copysave area " .. ss_dir .. "/" .. ss_name .. " && " .. notify_snip .. " && " .. unfreeze))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("grimblast --freeze copysave area " .. ss_dir .. "/" .. ss_name .. " && " .. notify_snip .. " && " .. unfreeze))
-- ⌄⌄⌄ NEW GEMINI FIX 4.14.2026! nvm doesnt save ahhahha
-- Alt + Shift + S: Snip with box (Saves to file AND copies to clipboard)
-- hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd('pkill slurp || grim -g "$(slurp -d)" - | tee "$ss_dir/$ss_name" | wl-copy && $notify'))

-- Ctrl + Print: Focused Window
-- hl.bind("CONTROL + Print", hl.dsp.exec_cmd("grimblast --freeze copysave active $ss_dir/$ss_name && $notify"))
hl.bind("CONTROL + Print", hl.dsp.exec_cmd("grimblast --freeze copysave active " .. ss_dir .. "/" .. ss_name .. " && " .. notify_window .. " && " .. unfreeze))

-- Shift + Print: All monitors
-- hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grimblast --freeze copysave screen $ss_dir/$ss_name && $notify"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grimblast --freeze copysave screen " .. ss_dir .. "/" .. ss_name .. " && " .. notify_allmon .. " && " .. unfreeze))

-- Alt + Print: Current monitor only
-- hl.bind("ALT + Print", hl.dsp.exec_cmd("grimblast --freeze copysave output $ss_dir/$ss_name && $notify"))
hl.bind("ALT + Print", hl.dsp.exec_cmd("grimblast --freeze copysave output " .. ss_dir .. "/" .. ss_name .. " && " .. notify_curmon .. " && " .. unfreeze))
-- hl.bind("SUPER + Print", hl.dsp.exec_cmd("grimblast --freeze copysave output $ss_dir/$ss_name && $notify-curmon && $unfreeze"))

-- hl.bind("Print", hl.dsp.exec_cmd("grimblast --freeze copysave output $ss_dir/$ss_name && $notify-curmon && $unfreeze"))
hl.bind("Print", hl.dsp.exec_cmd("grimblast --freeze copysave output " .. ss_dir .. "/" .. ss_name .. " && " .. hyprnotify .. " && " .. unfreeze))
hl.bind("SUPER + Print", hl.dsp.exec_cmd("grimblast --freeze copysave output " .. ss_dir .. "/" .. ss_name .. " && " .. hyprnotify .. " && " .. unfreeze))


-- Force kill everything if the screen gets stuck
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd("pkill -9 hyprpicker || pkill -9 slurp || pkill -9 still"))



-- OCR
local OCR4Linux_ENG = "/usr/bin/OCR4Linux --lang eng"
local OCR4Linux = "/usr/bin/OCR4Linux"

hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(OCR4Linux_ENG)) -- OCR4Linux with English only
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(OCR4Linux)) -- OCR4Linux with interactive selection
























-- ###################### misc custom ############################################
-- 7.29 org
--   - controls
--   - menus
--   - software shortcuts



-- ########## controls ##########

-- Alt + Q (or any key) to toggle media
hl.bind("ALT + Q", hl.dsp.exec_cmd("playerctl play-pause"))
-- alt r to skip
hl.bind("ALT + R", hl.dsp.exec_cmd("playerctl next"))
-- 3.26.2026 - alt d to go back (? testing out)
-- hl.bind("ALT + D", hl.dsp.exec_cmd("playerctl previous"))
-- 4.14.2026 - yesteday relized i had it as alt w on chromebook bc of chromeos stupidity lol
hl.bind("ALT + W", hl.dsp.exec_cmd("playerctl previous"))


-- Move window with mainMod + LMB (Left Mouse Button)
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })

-- Resize window with mainMod + RMB (Right Mouse Button)
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- lock lol
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))


-- Toggle trackpad
hl.bind("SUPER + CONTROL + T", hl.dsp.exec_cmd("~/scripts/toggle-trackpad.sh"))
-- note: original had an empty key which is invalid; left commented
-- hl.bind("SUPER + CONTROL + ", hl.dsp.exec_cmd("~/scripts/toggle-trackpad.sh"))

-- dock
-- hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("killall nwg-dock-hyprland || nwg-dock-hyprldand -d"))
hl.bind(mainMod .. " + CTRL + D", hl.dsp.exec_cmd("~/scripts/nitro-dock-launch.sh"))
----- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/waybar/scripts/nitrolaunch.sh"))
-- hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("pkill -f nwg-dock-hyprland; sleep 0.5; nwg-dock-hyprland -d -x -mb 10 -p bottom -i 25"))
-- hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd("nwg-dock-hyprland"))

-- 7.29.2026 edit:
-- adds notif bc quickshell doesnt blink when hyprland reloads like waybar does lol
-- hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd('hyprctl reload && notify-send "Hyprland" "Reloaded config" -i /usr/share/icons/Papirus-Dark/32x32/apps/hyprland.svg'))
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd('hyprctl reload && hyprctl notify -1 2250 "rgb(60D4E9)" "hyprland config reloaded!"'))
-- hyprctl notify -1 2250 "rgb(60D4E9)" "hyprland config reloaded!"
-- "Hyprland" "Config reloaded!"


-- Brightness control
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true })

-- Bluetooth Menu (bzmenu)
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("bzmenu -l rofi"))

-- Bluetooth reconnect (disconnect + reconnect current device) - from deepseek in opencode! lol
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd("~/scripts/bluetooth-reconnect.sh"))


hl.bind(mainMod .. " + CONTROL + 1", hl.dsp.workspace.move({ workspace = 1, monitor = 1 })) -- note: original was moveworkspacetomonitor, 1 (assumes monitor ID)
hl.bind(mainMod .. " + CONTROL + 2", hl.dsp.workspace.move({ workspace = 2, monitor = 2 }))


-- fullscreen
hl.bind("ALT + F", hl.dsp.window.fullscreen({ mode = 0 }))


-- toggle default window mode behavior
-- Toggle: If the 'floating' file exists, delete it and set to TILE.
-- If it doesn't exist (fails), create it and set to FLOAT.
-- hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd('rm /tmp/hypr_tile && hyprctl keyword windowrulev2 "float,class:.*" && notify-send "Hyprland" "Mode: Floating" || touch /tmp/hypr_tile && hyprctl keyword windowrulev2 "tile,class:.*" && notify-send "Hyprland" "Mode: Tiling"'))

-- Toggle between "Global Float" and "Global Tile"
hl.bind(mainMod .. " + CTRL + F", hl.dsp.exec_cmd("~/.config/hypr/hypr-scripts/toggle-default-float.sh"))


-- network restart - 5.8.2026 - nvm needs sudo lol
-- hl.bind("SUPER + CTRL + N", hl.dsp.exec_cmd("sudo systemctl restart NetworkManager"))


-- 09.12.2026 - generi overview haha
-- Decrease volume (Alt + semicolon)
hl.bind("ALT + semicolon", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"), { repeating = true, locked = true })

-- Increase volume (Alt + apostrophe)
hl.bind("ALT + apostrophe", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"), { repeating = true, locked = true })















-- ########## menus + utilities ##########

-- Toggle $menu with Super+R (name must match $menu)
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("pkill rofi || $menu"))

-- Toggle $menu with Alt+Space (name must match $menu)
hl.bind("ALT + SPACE", hl.dsp.exec_cmd("pkill rofi || " .. (menu or "$menu")))

-- alt num keys idk
-- hl.bind("ALT + 1", hl.dsp.exec_cmd("pkill -x rofi; rofi -show drun -theme " .. rofiTheme))
-- hl.bind("ALT + 2", hl.dsp.exec_cmd("pkill -x rofi; rofi -show run -theme " .. rofiTheme))
-- hl.bind("ALT + 3", hl.dsp.exec_cmd("pkill -x rofi; rofi -show filebrowser -theme " .. rofiTheme))


-- macos ver lol
-- hl.bind("CTRL + SPACE", hl.dsp.exec_cmd("pkill rofi || $menu"))

-- 5.8.2026 - rofi calc
-- Toggle $menu with Alt+Space (name must match $menu)
-- hl.bind("CTRL + SPACE", hl.dsp.exec_cmd("rofi -show calc -modi calc"))
-- macos ver lol
hl.bind("SUPER + space", hl.dsp.exec_cmd("rofi -show calc -modi calc"))

-- Toggle wofi with Ctrl+Space
-- hl.bind("CTRL + SPACE", hl.dsp.exec_cmd("pkill wofi || wofi --show drun"))


-- clipboard manager
-- hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
-- new 3.25.2026 add image previews
-- hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("/home/nitro/scripts/cliphist-img-previews.sh | cliphist list | rofi -dmenu | cliphist decode | wl-copy"))
-- format help: bind = SUPER, V, exec, path/to/script | rofi -dmenu -display-columns 2 | wl-copy
-- The script already calls 'cliphist list' internally, so it should be the start of the pipe
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("/home/nitro/scripts/cliphist-img-previews.sh | rofi -dmenu -display-columns 2 | cliphist decode | wl-copy"))


-- hyprspace lol
-- hl.bind(mainMod .. " + SHIFT + TAB", hl.dsp....) -- overview:toggle (plugin?)
hl.bind(mainMod .. " + TAB", hl.dsp.exec_cmd("rofi -show window"))



-- emoji picker
-- hl.bind("SUPER + period", hl.dsp.exec_cmd("pkill smile || smile"))
-- hl.bind("SUPER + grave", hl.dsp.exec_cmd("pkill smile || smile"))
hl.bind("SUPER + grave", hl.dsp.exec_cmd("pkill rofi || rofi -show emoji"))



-- 5.18.2026 - ALT TAB window management ft. snappy-switcher
hl.bind("ALT + Tab", hl.dsp.exec_cmd("snappy-switcher next"))
hl.bind("ALT + SHIFT + Tab", hl.dsp.exec_cmd("snappy-switcher prev"))


-- 6.11.2026 - matuwall - "awww" wallpaper swithcer
-- Toggle
-- hl.bind("ALT + SHIFT + B", hl.dsp.exec_cmd("matuwall --toggle"))


-- colorpicker (ie-r)
-- https://github.com/miaupaw/ie-r/tree/master
-- pkill -SIGUSR1 ie-r   # activate color picker
-- pkill -SIGUSR2 ie-r   # open color history menu
-- github example - # bind = ALT SHIFT, C, exec, pkill -SIGUSR1 ie-r
hl.bind("SUPER + SHIFT + C", hl.dsp.exec_cmd("pkill -SIGUSR1 ie-r"))
hl.bind("SUPER + SHIFT + X", hl.dsp.exec_cmd("pkill -SIGUSR2 ie-r"))

-- 8.19.2026
-- hl.bind("ALT + J", hl.dsp.send_shortcut({ key = "end" }))
-- hl.bind("ALT + K", hl.dsp.send_shortcut({ key = "home" }))


-- 08.26.2026
hl.bind("SUPER + N", hl.dsp.exec_cmd("hyprctl dismissnotify"))








-- ########### software shortcuts ##########

-- temrinal with super + enter
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
-- ONE HANDED TERMINAL
hl.bind("ALT + CTRL + RETURN", hl.dsp.exec_cmd(terminal))


-- waybar reload
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/waybar/scripts/nitrolaunch.sh"))
-- edit 7.26.2026 bc quickshell lol
-- hl.bind("ALT + CTRL + R", hl.dsp.exec_cmd("~/.config/waybar/scripts/nitrolaunch.sh"))
-- 11.25.2026 reverted btw

-- quickshell reload!!! - 7.26.2026
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/quickshell/reload.sh"))
-- 11.25.2026 update
hl.bind("ALT + CTRL + R", hl.dsp.exec_cmd("~/.config/quickshell/reload.sh"))



-- Sublime Text
-- edit to shift c -  7.28.2026 (am)
-- hl.bind("SUPER + C", hl.dsp.exec_cmd("pkill subl || subl"))
hl.bind("SUPER + CTRL + C", hl.dsp.exec_cmd("pkill subl || subl"))


-- Zed - 3.13.2026
-- hl.bind("SUPER + SHIFT + Z", hl.dsp.exec_cmd("pkill zeditor || zeditor"))
-- 7.28.2026 (am) lol
hl.bind("SUPER + C", hl.dsp.exec_cmd("zeditor"))


-- hyprexpo 3.1.2026 10:55p
-- hl.bind(mainMod .. " + TAB", ...) -- hyprexpo:expo, toggle

-- 3.4.2026 @ 11:10am post-sat
-- Copy Firefox URL with Ctrl+Shift+C (only when Firefox is active)
-- Refined Copy URL script
-- hl.bind("CONTROL + SHIFT + c", hl.dsp.exec_cmd('wtype -M ctrl "l" -m ctrl && sleep 0.1 && wtype -M ctrl "c" -m ctrl && sleep 0.1 && wtype Escape'))



-- pavucontrol - 4.6.2026 - AUDIO MANAGEMENT - updated 5.10.2026
hl.bind("SUPER + SHIFT + A", hl.dsp.exec_cmd("[workspace special:sinkswitch] kitty --class kitty-sinkswitch -e ~/scripts/sinkswitch.sh -exclude 46"))

hl.bind("SUPER + A", hl.dsp.exec_cmd("pkill pavucontrol || pavucontrol"))

-- windowrule stays as-is for now (rules are separate in Lua; convert later if you want)
-- windowrule = match:class kitty-sinkswitch, monitor eDP-1, float on, move 875 35, size 480 160



-- 6.17.2026 - zen
-- # 7.29.2026 - forgor abt this one lol
-- 8.3.2026 edited from `zen` to `zen-browser` to actually work lol
hl.bind("SUPER + K", hl.dsp.exec_cmd("zen-browser"))
hl.bind("ALT + CTRL + K", hl.dsp.exec_cmd("zen-browser"))


-- 8.17.2026
hl.bind("ALT + V", hl.dsp.exec_cmd("espanso match exec -t !ti"))
-- hl.bind("ALT + V", hl.dsp.exec_cmd("!ti | wl-copy && wtype -M ctrl v"))


-- 8.21.2026
hl.bind("SUPER + SHIFT + G", hl.dsp.exec_cmd("github-desktop"))



















-- ############### scrolling layout! #############################################
-- 3.9.2026
-- Switch between Dwindle and Scrolling layouts
----- hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("~/.config/hypr/hypr-scripts/toggle-layout.sh"))

-- Scrolling-specific navigation - gemini/gemini overview i think haha
-- hl.bind(mainMod .. " + period", hl.dsp.layout("focus right"))
-- hl.bind(mainMod .. " + comma", hl.dsp.layout("focus left"))
-- hl.bind(mainMod .. " + R", hl.dsp.layout("cycleactive")) -- Cycle through preset window sizes


-- Master layout
-- hl.bind(mainMod .. " + M", hl.dsp.layout("addmaster"))
-- hl.bind(mainMod .. " + SHIFT + M", hl.dsp.layout("removemaster"))
-- hl.bind(mainMod .. " + H", hl.dsp.layout("mfact -0.05"))
-- hl.bind(mainMod .. " + L", hl.dsp.layout("mfact +0.05"))

-- Scrolling layaut ##############################################
-- move the view by columns
-- hl.bind(mainMod .. " + slash", hl.dsp.layout("move +col"), { repeating = true })
-- hl.bind(mainMod .. " + comma", hl.dsp.layout("move -col"), { repeating = true })
hl.bind(mainMod .. " + slash", hl.dsp.layout("focus r"), { repeating = true })
hl.bind(mainMod .. " + comma", hl.dsp.layout("focus l"), { repeating = true })

hl.bind("CTRL + ALT + slash", hl.dsp.layout("focus r"), { repeating = true })
hl.bind("CTRL + ALT + comma", hl.dsp.layout("focus l"), { repeating = true })

-- one hand shortcuts
hl.bind("CTRL + ALT + D", hl.dsp.layout("focus r"), { repeating = true })
hl.bind("CTRL + ALT + A", hl.dsp.layout("focus l"), { repeating = true })
hl.bind("CTRL + ALT + SHIFT + D", hl.dsp.layout("swapcol r"), { repeating = true })
hl.bind("CTRL + ALT + SHIFT + A", hl.dsp.layout("swapcol l"), { repeating = true })


-- move windows between columns / directions (promotes to new column at right edge)
hl.bind(mainMod .. " + SHIFT + slash", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + SHIFT + comma", hl.dsp.layout("swapcol l"))
-- one hand column move
-- hl.bind("CTRL + ALT + SHIFT + D", hl.dsp.layout("swapcol r"))
-- hl.bind("CTRL + ALT + SHIFT + A", hl.dsp.layout("swapcol l"))
-- hl.bind(mainMod .. " + SHIFT + slash", hl.dsp.layout("movewindowto r"))
-- hl.bind(mainMod .. " + SHIFT + comma", hl.dsp.layout("movewindowto l"))
-- hl.bind(mainMod .. " + SHIFT + up", hl.dsp.layout("movewindowto u"))
-- hl.bind(mainMod .. " + SHIFT + down", hl.dsp.layout("movewindowto d"))


-- resize current column
hl.bind(mainMod .. " + equal", hl.dsp.layout("colresize +0.1"))
hl.bind(mainMod .. " + minus", hl.dsp.layout("colresize -0.1"))

-- one hand keybind
hl.bind(" CTRL + ALT + equal", hl.dsp.layout("colresize +0.1"))
hl.bind(" CTRL + ALT + minus", hl.dsp.layout("colresize -0.1"))

-- hl.bind(mainMod .. " + c", hl.dsp.layout("colresize +conf"))      -- cycle to next preset width
-- hl.bind(mainMod .. " + x", hl.dsp.layout("colresize -conf"))      -- cycle backward
hl.bind(mainMod .. " + SHIFT + equal", hl.dsp.layout("colresize +conf")) -- cycle to next preset width
hl.bind(mainMod .. " + SHIFT + minus", hl.dsp.layout("colresize -conf")) -- cycle backward

-- custom: add granular tape movement
hl.bind(mainMod .. " + bracketright", hl.dsp.layout("move +200"))
hl.bind(mainMod .. " + bracketleft", hl.dsp.layout("move -200"))



-- column management - (mostly) REDUNANT AND USELESS
hl.bind(mainMod .. " + apostrophe", hl.dsp.layout("colresize 1"))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.layout("colresize 1"))

hl.bind(mainMod .. " + SHIFT + apostrophe", hl.dsp.layout("promote")) -- put focused window in a new column
hl.bind(mainMod .. " + G", hl.dsp.layout("togglefit")) -- toggle center vs fit - idk if works with built-in hyprland scrolling
-- hl.bind(mainMod .. " + apostrophe", hl.dsp.layout("swapcol r")) -- swap this column to the right
-- hl.bind(mainMod .. " + semicolon", hl.dsp.layout("swapcol l")) -- swap to the left


-- Toggle scrolling follow focus
hl.bind(mainMod .. " + SHIFT + CTRL + F", hl.dsp.exec_cmd("~/.config/hypr/hypr-scripts/toggle-scrolling-focus.sh"))