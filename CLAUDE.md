# Neovim config

NvChad v2.5 (imported as a plugin) with lazy.nvim.

## Layout
- `lua/plugins/init.lua`: plugin specs, treesitter parsers
- `lua/configs/lspconfig.lua`: enabled LSP servers
- `lua/configs/conform.lua`: formatters (no format on save)
- `lua/chadrc.lua`: dark theme and UI
- `lua/{options,mappings,autocmds}.lua`: editor settings

## Theme
`lua/autocmds.lua` follows the macOS light/dark appearance at startup and on focus. Its `themes` table picks both themes; keep its dark entry equal to the theme in `chadrc.lua`.

## Adding a language
1. Add the LSP server, formatter and parsers in the three files above.
2. Install the tools with Homebrew or the language toolchain. Mason is not on PATH.

## Check
- Lua style: `.stylua.toml`.
- Verify changes in `nvim --headless`. For LSP, run `:doautocmd User FilePost` and `:e` first, or no server attaches.
- Headless `+` commands run before `VimEnter`. Fire it yourself to test startup autocmds.

## Commits
Subject line of max 70 chars, a blank line, then a 2 line decision log in the body:
```
Decision: <what was chosen>
Why: <the reason, or the option rejected>
```
