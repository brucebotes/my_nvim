return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
		"MunifTanjim/nui.nvim",
	},
	config = function()

    require("neo-tree").setup({
      filesystem = {
        hijack_netrw_behavior = "disabled",
                             -- "open_default",
                             -- "open_current",
                             -- "disabled",
      }
    })
		vim.keymap.set("n", "<C-n>", ":Neotree toggle<CR>", {})
		vim.keymap.set("n", "<leader>bf", ":Neotree buffers reveal float<CR>", {})
	end,
	view = {
		preserve_window_proportions = true,
	},
}
