return {
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000,
    opts = {
      options = {
        cursorline = true,
      },
      styles = {
        comments = "italic",
        keywords = "italic",
        functions = "bold",
        methods = "bold",
      },
    },
    init = function()
      -- Toggle between dark and light themes
      function om.ToggleTheme()
        if vim.o.background == "dark" then
          vim.cmd("set background=light")
          vim.cmd("colorscheme onelight")
        else
          vim.cmd("set background=dark")
          vim.cmd("colorscheme onedark")
        end
      end

      -- Set default theme
      vim.cmd("colorscheme onedark")
    end,
  },
}
