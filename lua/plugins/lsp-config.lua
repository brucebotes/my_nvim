return {
  {
    "williamboman/mason.nvim", -- enables nvim to download and install lsp's to our machine
    lazy = false,
    config = function()
      require("mason").setup()
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim", -- ensuresm, registers and instructs masson to install lsp's
    lazy = false,
    opts = {
      auto_install = true,
    },
    -- config = function ()
    --   require("mason-lspconfig").setup({
    --     ensure_installed = {"lua_ls", "tsserver", "html", "rust_analyzer"}
    --   })
    -- end
  },
  {
    "neovim/nvim-lspconfig", -- enables nvim to talk to lsp's
    lazy = false,
    config = function()
      local capabilities = require('cmp_nvim_lsp').default_capabilities()

      local lspconfig = require("lspconfig")
      lspconfig.rust_analyzer.setup({
        capabilities = capabilities
      })
      lspconfig.tsserver.setup({
        capabilities = capabilities
      })
      lspconfig.html.setup({
        capabilities = capabilities
      })
      lspconfig.lua_ls.setup({
        capabilities = capabilities
      })

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
    end,
  },
}
