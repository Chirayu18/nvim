return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "mason-org/mason.nvim",
    "mason-org/mason-lspconfig.nvim",
    {
      "saghen/blink.cmp",
      dependencies = { "rafamadriz/friendly-snippets", "onsails/lspkind.nvim" },
      version = "*",
      opts = {
        sources = {
          default = { "lsp", "path", "snippets", "buffer" },
        },
        completion = {
          accept = { auto_brackets = { enabled = true } },
          documentation = {
            auto_show = true,
            auto_show_delay_ms = 250,
            window = { border = "rounded" },
          },
          menu = {
            border = "rounded",
            draw = {
              columns = { { "kind_icon", "label", gap = 1 }, { "kind" } },
            },
          },
        },
        keymap = {
          ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
          ["<C-e>"] = { "hide", "fallback" },
          ["<CR>"] = { "accept", "fallback" },
          ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
          ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        },
        signature = { enabled = true },
      },
    },
    {
      "stevearc/conform.nvim",
      event = { "BufWritePre" },
      cmd = { "ConformInfo" },
      opts = {
        format_on_save = {
          timeout_ms = 500,
          lsp_fallback = true,
        },
        formatters_by_ft = {
          python = { "black", "isort" },
          cpp = { "clang_format" },
        },
      },
    },
  },
  config = function()
    local capabilities = vim.lsp.protocol.make_client_capabilities()

    local has_blink, blink = pcall(require, "blink.cmp")
    if has_blink then
      capabilities = vim.tbl_deep_extend("force", capabilities, blink.get_lsp_capabilities())
    end

    -- LSP keymaps
    om.create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
      callback = function(event)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
        end

        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("gr", vim.lsp.buf.references, "Find references")
        map("gI", vim.lsp.buf.implementation, "Go to implementation")
        map("gy", vim.lsp.buf.type_definition, "Go to type definition")
        map("K", vim.lsp.buf.hover, "Hover documentation")
        map("ga", vim.lsp.buf.code_action, "Code action")
        map("grn", vim.lsp.buf.rename, "Rename")
        map("gf", vim.diagnostic.open_float, "Show diagnostics")
        map("[d", function()
          vim.diagnostic.jump({ count = -1, float = true })
        end, "Previous diagnostic")
        map("]d", function()
          vim.diagnostic.jump({ count = 1, float = true })
        end, "Next diagnostic")
        map("gq", function()
          require("conform").format({ async = true, lsp_format = "fallback" })
        end, "Format buffer")
      end,
    })

    -- Mason setup
    require("mason").setup({ ui = { border = "single" } })
    require("mason-lspconfig").setup({
      ensure_installed = {
        "pyright", -- Python
        "clangd", -- C++
      },
      handlers = {
        function(server_name)
          require("lspconfig")[server_name].setup({ capabilities = capabilities })
        end,
      },
    })

    -- Diagnostic configuration
    vim.diagnostic.config({
      severity_sort = true,
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "",
          [vim.diagnostic.severity.WARN] = "",
          [vim.diagnostic.severity.INFO] = "",
          [vim.diagnostic.severity.HINT] = "",
        },
      },
      underline = true,
      update_in_insert = false,
      virtual_text = {
        spacing = 4,
        prefix = "●",
      },
    })
  end,
}
