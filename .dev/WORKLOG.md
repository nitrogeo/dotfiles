# Dotfiles Worklog

Timeline of work on this repo. **Newest entries first.**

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
