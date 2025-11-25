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
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<C-p>", builtin.find_files, {})
			vim.keymap.set("n", "<leader>en", function()
				--local opts = require('telescope.themes').get_dropdown({
				--    local opts = require('telescope.themes').get_ivy({
				-- cwd = vim.fn.stdpath("config"),
				--    })
				--builtin.find_files(opts)
        builtin.find_files({
          cwd = vim.fn.stdpath("config")
        })
			end)
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
			vim.keymap.set("n", "<leader>fb", builtin.buffers, {})

			require("telescope").load_extension("ui-select")
		end,
	},
}
