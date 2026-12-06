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
- **Validation:** `code --list-extensions | grep -i lua` → `sumneko.lua`. Diagnostics on `hypr.lua` reduce to one real warning (line 245, `colors` gradient given an `integer`). **Not verified:** live completions inside the running VS Code window — needs a window reload.
- **Follow-ups:**
  - [ ] Reload the VS Code window to activate the extension.
  - [ ] Optional: add `"workspace.ignoreDir": ["./old-hypr-lua"]` to `.luarc.json` — that stale folder produces ~58 of the 59 warnings.

— Model: DeepSeek V4.1 Flash Free (opencode, provider: opencode)
