return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local filetype = args.match
          local lang = vim.treesitter.language.get_lang(filetype)
          if vim.treesitter.language.add(lang) then
            vim.treesitter.start()
          end
        end,
      })
    end,
    config = function()
      require("nvim-treesitter").setup({})

      -- Only install missing parsers, not every startup
      local wanted = { "python", "cpp", "c", "lua", "vim", "vimdoc", "markdown", "markdown_inline", "bash", "json", "yaml" }
      local missing = {}
      for _, lang in ipairs(wanted) do
        if not pcall(vim.treesitter.language.add, lang) then
          table.insert(missing, lang)
        end
      end
      if #missing > 0 then
        require("nvim-treesitter").install(missing)
      end
    end,
  },
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = true,
      enable_moveright = true,
    },
  },
}
