# Dotfiles Worklog

Timeline of work on this repo. **Newest entries first.**

---

## 12.25.2026 12:17am CST — Trackpad toggle no-op: `hyprctl keyword` was removed in Hyprland 0.57's Lua config

- **Overview:** The `SUPER + CONTROL + T` shortcut ran `~/scripts/toggle-trackpad.sh`, but it only flipped `/tmp/touchpad_state` and sent the "Disabled/Enabled" notification while leaving the touchpad active. `.config/hypr/hyprland.lua` binds the shortcut correctly (`modmask 68`, key `T`), so the fault was the script's runtime command, not the Lua keybind.
- **Root cause:**
  - Hyprland 0.57.2 (`configProvider: lua`) removed the legacy `keyword` IPC command. `hyprctl keyword "device[...]:enabled" false` replies `unknown request` with exit code `0`, which the script never checked.
  - Because the state file still flipped, it read `disabled` while the ELAN touchpad was actually enabled and producing touch/tap events in `hyprland.log`. That is the "half-works" behavior, and why taps/click behavior never went away.
  - Hyprland only exposes `hl.device({ name = ..., enabled = ... })` (via `hyprctl eval`) for runtime device state, and `hl.device()` has no getter; reload also clears runtime overrides and resets the touchpad to enabled.
  - Adjacent unused copy `scripts/scripts/222toggle-trackpad copy.sh` is broken too: `hyprctl -j devices` `.enabled` is null, so its `if` always falls into the enable branch (and it still calls `keyword`). Left untouched because nothing binds it.
  - The hardware glitch itself is visible in the log as libinput `ELAN0712:00 04F3:30FD Touchpad: kernel bug: Touch jump detected and discarded.` (rate-limited after 5); disabling the device is only a workaround for that.
- **What changed:**
  - `scripts/scripts/toggle-trackpad.sh`: now calls `hyprctl eval "hl.device({ name = '$DEVICE', enabled = $ENABLED })"`, checks the reply is `ok` before updating state/notification, and reports failure instead of lying. Also quotes state-file reads and writes.
  - `hypr/.config/hypr/hyprland.lua`: added a `hl.on("config.reloaded", ...)` hook that removes `/tmp/touchpad_state`, because reload re-enables the touchpad and the script's saved state would otherwise desync again.
- **Validation:**
  - Confirmed shortcut bind exists: `hyprctl -j binds` → `modmask: 68`, `key: "T"`, `exec_cmd`.
  - Confirmed `hyprctl keyword ...` returns `unknown request` on 0.57.2; `hyprctl eval 'hl.device(...)'` returns `ok`.
  - Ran the fixed script twice: `first=0 state=disabled`, `second=0 state=enabled`; `hyprctl configerrors` empty and the auto-reload hook removed the stale state file.
  - Checked Hyprland 0.57.2 source: `setPointerConfigs()` reads device `enabled` and calls `libinput_device_config_send_events_set_mode(...DISABLED)` / detaches the pointer.
  - **Not verified physically:** whether touching the touchpad while disabled produces no events (source path + `ok` reply confirm the setting, but no manual touch test was done).
- **Follow-ups:**
  - [ ] Optional: delete or rewrite unused `scripts/scripts/222toggle-trackpad copy.sh`.
  - [ ] Optional: investigate ELAN `Touch jump detected` hardware/libinput glitch separately from the toggle script.

— Model: DeepSeek V4.1 Flash Free (opencode, provider: opencode)

---

## 12.06.2026 02:35am CST — Hyprland Lua schema didn't work because VS Code had no Lua server

- **Overview:** `.luarc.json` in `hypr/.config/hypr/` was correct all along; nothing was reading it. VS Code had 32 extensions and none of them was a Lua language server, so no `lua-language-server` process ever started. Followed the "How to Rice Hyprland in Lua" guide, which sets up the config half only.
- **What changed:**
  - Installed the VS Code extension `sumneko.lua` v3.19.2 (same server version as the system `lua-language-server` 3.19.2-1).
  - No repo files changed. `.luarc.json` untouched:
    `workspace.library: ["/usr/share/hypr/stubs"]`, `runtime-version: "Lua 5.5"`, `workspace.checkThirdParty: false`.
- **Root cause evidence:**
  - Running the system server in that folder (`lua-language-server --check=.`) resolves `hl.*` from `/usr/share/hypr/stubs/hl.meta.lua` (owned by `hyprland 0.56.2-3`).
  - Same two files copied to a scratch dir without `.luarc.json`: **141** `undefined-global` warnings. With it: none.
  - Lua 5.5 is a valid value in 3.19.2 (changelog: "Support Lua 5.5", "Upgraded to Lua 5.5").
  - VS Code workspace storage confirmed the open folder is `.../hypr/.config/hypr`, so the workspace root was never the problem.
- **Follow-up added 02:36pm CST:** `"workspace.ignoreDir": ["./old-hypr-lua"]` in `.luarc.json`. Safe: nothing in the live config requires that folder (`hypr.lua` requires only `monitors`).
- **Validation:** `code --list-extensions | grep -i lua` → `sumneko.lua`. `.luarc.json` parses as valid JSON. Workspace diagnostics went **59 problems in 5 files → 2 problems in 1 file**; the remaining two are real type mismatches in `hypr.lua` (line 248 `explicit_column_widths = 0.5,0.67,0.7,0.8,1.0` is a Lua comma list, so only `0.5` is assigned and the rest become array entries — the stub wants a string; line 265 `color = 0xee1a1a1a` where a string is expected). **Not verified:** live completions inside the running VS Code window — needs a window reload.
- **Follow-ups:**
  - [ ] Reload the VS Code window to activate the extension.
  - [ ] Decide whether to fix the two real warnings in `hypr.lua` (248, 265) or leave them.

— Model: DeepSeek V4.1 Flash Free (opencode, provider: opencode)
