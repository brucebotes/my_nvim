local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
-- add lazy path to runtime path
vim.opt.rtp:prepend(lazypath)

-- load our vim settings
require("vim-options")
-- enable Lazy loading of plugins
require("lazy").setup("plugins") -- load plugins from the plugings module ie ./lua/plugins.lua or ./lua/plugins/init.lua or ./lua/plugins/..

-- Lsp configuration - create capabilities etc.
-- Here we setup static behavior for LSP
vim.lsp.config("*", {
  capabilities = {
    textDocument = {
      semanticTokens = {
        multilineTokenSupport = true,
      },
    },
  },
  root_markers = { ".git" },
})

-- Define Lsp definition for clangd
vim.lsp.config("clangd", {})
vim.lsp.config("html", {
  filetypes = { "html", "templ" },
})
vim.lsp.config("htmx", {
  filetypes = { "html", "templ" },
})
vim.lsp.config("tailwindcss", {})
vim.lsp.config("emmet_language_server", {})
vim.lsp.config("neocmake", {})

-- Auto activate LSP here
vim.lsp.enable("clangd")
vim.lsp.enable("ts_ls")
-- vim.lsp.enable("templ")
vim.lsp.enable("html")
vim.lsp.enable("lua_ls")
vim.lsp.enable("gopls")
vim.lsp.enable("sqlls")
vim.lsp.enable("htmx")
-- vim.lsp.enable("tailwindcss")
vim.lsp.enable("cssls")
vim.lsp.enable("cssmodules_ls")
-- vim.lsp.enable("zls")
vim.lsp.enable("emmet_language_server")
vim.lsp.enable("neocmake")
vim.lsp.enable("c3_language_server")

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then
      return
    end
    -- Auto-format ("lint") on save.
    -- Usually not needed if server supports "textDocument/willSaveWaitUntil".
    if vim.bo.filetype == "c" or vim.bo.filetype == "lua" then
      if client:supports_method("textDocument/formatting") then
        vim.api.nvim_create_autocmd("BufWritePre", {
          buffer = args.buf,
          callback = function()
            vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 1000 })
          end,
        })
      end
    end
  end,
})

--[[ NOT USED YET - BUT IT DOES SHOW HOW TO ADD AUTOCMD's
-- Here we can setup dynamic behavior for the LSP
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("my.lsp", {}),
  callback = function(args)
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
    if client:supports_method("textDocument/implementation") then
      -- Create a keymap for vim.lsp.buf.implementation ...
    end
    -- Enable auto-completion. Note: Use CTRL-Y to select an item. |complete_CTRL-Y|
    if client:supports_method("textDocument/completion") then
      -- Optional: trigger autocompletion on EVERY keypress. May be slow!
      -- local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
      -- client.server_capabilities.completionProvider.triggerCharacters = chars
      vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
    end
    -- Auto-format ("lint") on save.
    -- Usually not needed if server supports "textDocument/willSaveWaitUntil".
    if
        not client:supports_method("textDocument/willSaveWaitUntil")
        and client:supports_method("textDocument/formatting")
    then
      vim.api.nvim_create_autocmd("BufWritePre", {
        group = vim.api.nvim_create_augroup("my.lsp", { clear = false }),
        buffer = args.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 1000 })
        end,
      })
    end
  end,
})
--]]
