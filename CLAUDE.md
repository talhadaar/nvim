# Neovim config

NvChad v2.5 (imported as a plugin) with lazy.nvim.

## Layout
- `lua/plugins/init.lua`: plugin specs, treesitter parsers
- `lua/configs/lspconfig.lua`: enabled LSP servers
- `lua/configs/conform.lua`: formatters (no format on save)
- `lua/chadrc.lua`: theme and UI
- `lua/{options,mappings,autocmds}.lua`: editor settings

## Adding a language
1. Add the LSP server, formatter and parsers in the three files above.
2. Install the tools with Homebrew or the language toolchain. Mason is not on PATH.

## Check
- Lua style: `.stylua.toml`.
- Verify changes in `nvim --headless`. For LSP, run `:doautocmd User FilePost` and `:e` first, or no server attaches.
