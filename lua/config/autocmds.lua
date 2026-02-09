-- Minimal autocmds - only essentials

-- Highlight yanked text
local augroup = vim.api.nvim_create_augroup("HighlightYankedText", { clear = true })
om.create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.highlight.on_yank()
  end,
  pattern = "*",
})
