local autocmds = {
  {
    name = "ReturnToLastEditingPosition",
    {
      "BufReadPost",
      function()
        if vim.fn.line("'\"") > 0 and vim.fn.line("'\"") <= vim.fn.line("$") then
          vim.fn.setpos(".", vim.fn.getpos("'\""))
          vim.api.nvim_feedkeys("zz", "n", true)
          vim.cmd("silent! foldopen")
        end
      end,
    },
  },
  {
    name = "FiletypeOptions",
    {
      "FileType",
      function()
        vim.keymap.set("n", "q", vim.cmd.close, { desc = "Close the current buffer", buffer = true })
      end,
      opts = {
        pattern = { "checkhealth", "help", "lspinfo", "qf" },
      },
    },
    {
      "FileType",
      ":setlocal shiftwidth=2 tabstop=2",
      opts = {
        pattern = { "lua", "json", "yaml", "html", "css" },
      },
    },
  },
  {
    name = "TerminalSettings",
    {
      "TermOpen",
      function()
        if vim.bo.filetype == "" or vim.bo.filetype == "toggleterm" then
          local opts = { silent = false, buffer = 0 }
          vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts)
        end
      end,
      opts = {
        pattern = "term://*",
      },
    },
  },
  {
    name = "RemoveWhitespaceOnSave",
    {
      "BufWritePre",
      [[%s/\s\+$//e]],
      opts = {
        pattern = { "*" },
      },
    },
  },
  {
    name = "HighlightYankedText",
    {
      "TextYankPost",
      function()
        vim.highlight.on_yank()
      end,
      opts = { pattern = "*" },
    },
  },
}

for _, group in ipairs(autocmds) do
  local group_name = group.name
  local augroup = vim.api.nvim_create_augroup(group_name, { clear = true })

  for _, autocmd in ipairs(group) do
    om.create_autocmd(autocmd[1], {
      group = augroup,
      callback = autocmd[2],
      pattern = autocmd.opts and autocmd.opts.pattern or "*",
    })
  end
end
