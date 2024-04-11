return {
	{
		"nvim-telescope/telescope-ui-select.nvim",
	},
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.5",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("telescope").setup({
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
					},
				},
			})
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<C-p>", builtin.find_files, {})
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
      vim.keymap.set("n", "<leader>l", builtin.buffers, {})
      -- This is the long way of doing it - BUT it is implied with the above single line
			--vim.keymap.set("n", "<leader>l", function()
			--	require("telescope.builtin").buffers({ sort_mru = true, sort_lastused = true })
			--end, {})

			require("telescope").load_extension("ui-select")
		end,
	},
}
