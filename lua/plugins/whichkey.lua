return {
	"folke/which-key.nvim",
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		preset = "helix",
		icons = {
			mappings = false,
			separator = " │ ",
		},
		win = {
			border = "rounded",
			title = true,
			title_pos = "center",
		}
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer Local Keymaps (which-key)",
		},
	},
}
