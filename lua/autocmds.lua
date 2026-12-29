require "nvchad.autocmds"

-- Files over 1MB get the "bigfile" filetype, so treesitter, LSP servers and
-- indent guides (excluded in plugins/init.lua) never attach to them.
vim.filetype.add {
  pattern = {
    [".*"] = {
      function(path)
        if vim.fn.getfsize(path) > 1024 * 1024 then
          return "bigfile"
        end
      end,
      { priority = math.huge },
    },
  },
}

-- .env files have no parser of their own; bash highlights them.
vim.treesitter.language.register("bash", "env")

-- Auto-hover LSP docs when the cursor rests. Fires on CursorHold, so cadence
-- is vim.o.updatetime (250ms, set by NvChad).
vim.g.auto_hover = true

local hover_shown = false

-- hover() tags its float with a window var named after its focus_id, so that
-- is how we find it again (see :h vim.lsp.util.open_floating_preview).
local function close_hover()
  local cur = vim.api.nvim_get_current_win()
  if vim.w[cur]["textDocument/hover"] then
    return -- cursor is inside the float; leave it so <leader>lh stays scrollable
  end

  hover_shown = false
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.w[win]["textDocument/hover"] then
      pcall(vim.api.nvim_win_close, win, true)
    end
  end
end

-- CursorMoved already dismisses the float; this covers keys that fire no
-- autocmd at all (<C-s>, toggles, z-commands, leader prefixes).
vim.on_key(function()
  if hover_shown then
    vim.schedule(close_hover)
  end
end, vim.api.nvim_create_namespace "auto_hover")

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    -- LspAttach fires once per client; clearing the group keeps one hover per buffer.
    vim.api.nvim_create_autocmd("CursorHold", {
      group = vim.api.nvim_create_augroup("auto_hover_" .. args.buf, { clear = true }),
      buffer = args.buf,
      callback = function()
        if not vim.g.auto_hover then
          return
        end
        -- focusable=false stops a second hover from jumping the cursor into the
        -- float; <leader>lh stays focusable for scrolling long docs.
        vim.lsp.buf.hover { focusable = false, silent = true }
        hover_shown = true
      end,
    })
  end,
})

-- Follow the macOS appearance, checked at startup and when Neovim regains focus.
-- A theme picked by hand is kept as long as it matches the system's light/dark mode.
if vim.fn.has "mac" == 1 then
  local themes = { dark = "default-dark", light = "github_light" }

  vim.api.nvim_create_autocmd({ "VimEnter", "FocusGained" }, {
    callback = function()
      -- The key only exists in dark mode; in light mode the command fails with no output.
      vim.system(
        { "defaults", "read", "-g", "AppleInterfaceStyle" },
        {},
        vim.schedule_wrap(function(res)
          local mode = vim.trim(res.stdout) == "Dark" and "dark" or "light"
          if vim.o.background ~= mode or require("base46").get_theme_tb "type" ~= mode then
            require("nvconfig").base46.theme = themes[mode]
            require("base46").load_all_highlights()
          end
        end)
      )
    end,
  })
end
