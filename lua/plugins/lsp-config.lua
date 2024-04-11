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

			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			local lspconfig = require("lspconfig")
			lspconfig.rust_analyzer.setup({
				capabilities = capabilities,
			})
			lspconfig.tsserver.setup({
				capabilities = capabilities,
			})
			lspconfig.html.setup({
				capabilities = capabilities,
			})
			lspconfig.lua_ls.setup({
				capabilities = capabilities,
			})
			lspconfig.gopls.setup({
				capabilities = capabilities,
			})

			lspconfig.emmet_language_server.setup({
				filetypes = {
					"css",
					"eruby",
					"html",
					"javascript",
					"javascriptreact",
					"less",
					"sass",
					"scss",
					"pug",
					"typescriptreact",
          "tmpl.go",
          "jet"
				},
				-- Read more about this options in the [vscode docs](https://code.visualstudio.com/docs/editor/emmet#_emmet-configuration).
				-- **Note:** only the options listed in the table are supported.
				init_options = {
					---@type table<string, string>
					includeLanguages = {},
					--- @type string[]
					excludeLanguages = {},
					--- @type string[]
					extensionsPath = {},
					--- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/preferences/)
					preferences = {},
					--- @type boolean Defaults to `true`
					showAbbreviationSuggestions = true,
					--- @type "always" | "never" Defaults to `"always"`
					showExpandedAbbreviation = "always",
					--- @type boolean Defaults to `false`
					showSuggestionsAsSnippets = false,
					--- @type table<string, any> [Emmet Docs](https://docs.emmet.io/customization/syntax-profiles/)
					syntaxProfiles = {},
					--- @type table<string, string> [Emmet Docs](https://docs.emmet.io/customization/snippets/#variables)
					variables = {},
				},
			})

			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
			vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, {})
			vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
			vim.keymap.set("n", "<leader>br", vim.lsp.buf.rename, {})
			vim.keymap.set("n", "<leader>bs", vim.lsp.buf.document_symbol, {})
			vim.keymap.set("n", "<leader>bf", vim.lsp.buf.references, {})
			vim.keymap.set("n", "<leader>bh", vim.lsp.buf.signature_help, {})
		end,
	},
}
