return {
  {
    "mason-org/mason.nvim",
    build = ":MasonUpdate",
    config = function()
      require("mason").setup()
    end,
  },

  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "mason-org/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },

    config = function()
      local capabilities =
        require("cmp_nvim_lsp").default_capabilities()

      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      -- Lua
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      })

      -- Python
      vim.lsp.config("pyright", {})

      -- JavaScript / TypeScript
      vim.lsp.config("ts_ls", {})

      -- C / C++
      vim.lsp.config("clangd", {})

      -- Dart / Flutter
      vim.lsp.config("dartls", {})

      vim.lsp.enable({
        "lua_ls",
        "pyright",
        "ts_ls",
        "clangd",
        "dartls",
      })
    end,
  },
}
