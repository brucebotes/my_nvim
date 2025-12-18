return {
	{
		"nvim-telescope/telescope-ui-select.nvim",
	},
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		},
		config = function()
			require("telescope").setup({
				defaults = {
					file_sorter = require("telescope.sorters").get_fzy_sorter,
				},
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
					fzf = {},
				},
				pickers = {
					buffers = {
						ignore_current_buffer = true,
						--sort_lastused = true,
						sort_mru = true,
						previewer = true,
					},
					find_files = {
						theme = "ivy",
					},
				},
			})

			require("telescope").load_extension("fzf")
			require("telescope").load_extension("ui-select")

			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<C-p>", builtin.find_files, {})
			vim.keymap.set("n", "<leader>en", function()
        -- how to add telescope themes to individual builtin's
				--local opts = require('telescope.themes').get_dropdown({
				--    local opts = require('telescope.themes').get_ivy({
				-- cwd = vim.fn.stdpath("config"),
				--    })
				--builtin.find_files(opts)
				builtin.find_files({
					cwd = vim.fn.stdpath("config"),
				})
			end)
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
      -- use out very own Multi Grep instead
			--vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
			vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
			vim.keymap.set("n", "<leader>ep", function()
				builtin.find_files({
					cwd = vim.fs.joinpath(vim.fn.stdpath("data"), "lazy"),
				})
			end)

      require("config.telescope.multigrep").setup()
		end,
	},
}
