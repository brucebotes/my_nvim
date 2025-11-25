return {
	"Civitasv/cmake-tools.nvim",
	opts = {},
	config = function()
		require("cmake-tools").setup({
			cmake_dap_configuration = { -- debug settings for cmake
				name = "c",
				type = "lldb",
				request = "launch",
				stopOnEntry = false,
				runInTerminal = true,
				console = "integratedTerminal",
			},
		})
	end,
}
