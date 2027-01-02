return {
	'RRethy/base16-nvim',
	-- enabled = false,
	config = function()
		require('base16-colorscheme').with_config({
			telescope = true,
			telescope_borders = true,
			indentblankline = true,
			notify = true,
			ts_rainbow = true,
			cmp = true,
			illuminate = true,
			dapui = true,
		})
		require('pollen-theme').setup()
		require("dc.highlights").solid()
	end,
}
