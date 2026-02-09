return {
  "nvim-tree/nvim-web-devicons",
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      dashboard = {
        enabled = true,
        preset = {
          keys = {
            { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
            { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.picker.files()" },
            { icon = " ", key = "r", desc = "Recent Files", action = ":lua Snacks.picker.recent()" },
            { icon = " ", key = "g", desc = "Search Files", action = ":lua Snacks.picker.grep()" },
            { icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
            { icon = " ", key = "q", desc = "Quit", action = ":qa" },
          },
        },
      },
      notifier = { enabled = true },
      picker = { enabled = true },
      terminal = { enabled = true },
    },
    keys = {
      { "<C-c>",            function() Snacks.bufdelete() end,                     desc = "Delete buffer" },
      { "<C-f>",            function() Snacks.picker.files({ hidden = true }) end, desc = "Find files" },
      { "<C-b>",            function() Snacks.picker.buffers() end,                desc = "List buffers" },
      { "<Leader><Leader>", function() Snacks.picker.grep_buffers() end,           desc = "Search open buffers" },
      { "<Leader>g",        function() Snacks.picker.grep() end,                   desc = "Search files" },
      { "<Leader>r",        function() Snacks.picker.recent() end,                 desc = "Recent files" },
      { "<Leader>h",        function() Snacks.picker.notifications() end,          desc = "Notifications" },
      { "<C-x>",            function() Snacks.terminal.toggle() end,               mode = { "n", "t" },         desc = "Toggle terminal" },
      { "<Esc>",            "<C-\\><C-n>",                                         mode = "t",                  desc = "Exit terminal mode" },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "auto",
        component_separators = { left = "|", right = "|" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "diagnostics", "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      signs = {
        add = { text = "│" },
        change = { text = "│" },
        delete = { text = "_" },
        topdelete = { text = "‾" },
        changedelete = { text = "~" },
      },
    },
  },
}
