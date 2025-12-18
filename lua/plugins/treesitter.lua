return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			local config = require("nvim-treesitter.configs")
			local os_name = vim.loop.os_uname().sysname

			if os_name == "Darwin" then
				-- Load our C3 tree-sitter from local file
				local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
				parser_config.c3 = {
					install_info = {
						url = "~/projects/c3c/tree-sitter-c3",
						files = { "src/parser.c", "src/scanner.c" },
						branch = "main",
						generate_requires_npm = false,
						requires_generate_from_grammar = true,
					},
					sync_install = false, -- Set to true if you want to install synchronously
					auto_install = true, -- Automatically install when opening a file
					filetype = "c3", -- if filetype does not match the parser name
				}
			end

			config.setup({
				auto_install = true,
				highlight = { enable = true },
				indent = { enable = true },
			})
		end,
	},
}
