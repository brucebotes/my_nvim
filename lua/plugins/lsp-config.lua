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
    --     ensure_installed = {"lua_ls", "tsserver", "html", "rust_analyzer", "gopls"}
    --   })
    -- end
  },
  {
    "neovim/nvim-lspconfig", -- enables nvim to talk to lsp's
    lazy = false,
    config = function()
      -- neodev must be called before lspconfig
      require("neodev").setup({
        library = { plugins = { "nvim-dap-ui" }, types = true },
      })
      -- define some LSP key bindings
      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
      vim.keymap.set("n", "<leader>br", vim.lsp.buf.rename, {})
      vim.keymap.set("n", "<leader>bs", vim.lsp.buf.document_symbol, {})
      -- vim.keymap.set("n", "<leader>bf", vim.lsp.buf.references, {})
      vim.keymap.set("n", "<leader>bh", vim.lsp.buf.signature_help, {})
      -- toggle inlayhints
      vim.keymap.set("n", "<leader>ti", function()
        local current_value = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
        vim.lsp.inlay_hint.enable(not current_value, { bufnr = 0 })
      end, {})
    end,
  },
}
