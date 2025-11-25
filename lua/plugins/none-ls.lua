return {
	"nvimtools/none-ls.nvim",
	config = function()
		local null_ls = require("null-ls")
		null_ls.setup({
			debug = false,
			sources = {
				null_ls.builtins.formatting.stylua,
				null_ls.builtins.formatting.prettier,
				null_ls.builtins.formatting.clang_format.with({
					-- Optional: Specify extra arguments for clang-format
					-- For example, to use a .clang-format file in the project directory:
					extra_args = { "--style=file" },
					-- Or to specify a custom style directly:
					-- extra_args = { "--style={BasedOnStyle: LLVM, IndentWidth: 4}" },
				}),
        -- null_ls.builtins.formatting.cmake_format,
			},
		})

		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}
