local headers = require("dc.headers")
-- Snacks is insistent about removing the tabline and statusline from the dashboard
vim.api.nvim_create_autocmd('User', {
	pattern = 'SnacksDashboardOpened',
	callback = function()
		vim.o.laststatus = 3
	end
})

return {
	"TechnicalDC/snacks.nvim",
	priority = 1000,
	lazy = false,
	keys = {
		{ "<leader>gg", function() require("snacks").lazygit() end, desc = "Lazygit" },
		{ "<leader>dn", function() require("snacks").notifier.hide() end, desc = "Dismiss All Notifications" },
		{ "<leader>fn",  function() require("snacks").notifier.show_history() end, desc = "Notification History" },
		{ "<leader>fb",  function() require("snacks").picker.buffers() end,      desc = "Open buffers" },
		{ "<leader>fe",  function() require("snacks").picker.explorer() end,      desc = "Open explorer" },
		{ "<leader>fk",  function() require("snacks").picker.keymaps() end,      desc = "Keymaps" },
		{ "<leader>fi",  function() require("snacks").picker.icons() end,      desc = "Icons" },
		{ "<leader>fr",  function() require("snacks").picker.recent() end,      desc = "Open recent files" },
		{ "<leader>fhi", function() require("snacks").picker.highlights() end,      desc = "Open highlights" },
		{ "<leader>ff",  function() require("snacks").picker.files() end,   desc = "Open files" },
		{ "<leader>fF",  function()
			local opts = {
				dirs = { vim.fn.expand("%:h") }
			}
			require("snacks").picker.files(opts) end,
			desc = "Open files for current buffer"
		},
		{ "<leader>fc",  function() require("snacks").picker.colorschemes() end, desc = "Change colorscheme" },
		{ "<leader>fd",  function() require("snacks").picker.diagnostics() end,  desc = "Open diagnostics" },
		{ "<leader>fhl", function() require("snacks").picker.help() end,    desc = "Open help" },
		{ "<leader>fB", function() require("snacks").picker.grep_buffers() end, desc = "Grep Open Buffers" },
		{ "<leader>fW", function() require("snacks").picker.grep() end, desc = "Grep" },
		{ "<leader>fw", function() require("snacks").picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },
		{ "<leader>fm", function() require("snacks").picker.marks() end, desc = "Marks" },
		{ "<leader>fM", function() require("snacks").picker.man() end, desc = "Man" },
		{ "<leader>fs", function() require("snacks").picker.quickfix() end, desc = "Quickfix" },
		{ "<leader>fs", function() require("snacks").picker.lsp_symbols() end, desc = "LSP Symbols" },
		{ "<leader>fz", function() require("snacks").picker.zoxide() end, desc = "Zoxide" },
		{ "<leader>tt", function() require("snacks").terminal.toggle() end, desc = "Terminal" },
		{ "gd", function() require("snacks").picker.lsp_definitions() end, desc = "Goto Definition" },
		{ "gD", function() require("snacks").picker.lsp_declarations() end, desc = "Goto Declaration" },
		{ "gr", function() require("snacks").picker.lsp_references() end, nowait = true, desc = "References" },
		{ "gI", function() require("snacks").picker.lsp_implementations() end, desc = "Goto Implementation" },
		{ "gy", function() require("snacks").picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
		{ "gai", function() require("snacks").picker.lsp_incoming_calls() end, desc = "C[a]lls Incoming" },
		{ "gao", function() require("snacks").picker.lsp_outgoing_calls() end, desc = "C[a]lls Outgoing" },
	},
	opts = {
		-- your configuration comes here
		-- or leave it empty to use the default settings
		-- refer to the configuration section below
		bigfile = { enabled = true },
		dashboard = {
			enabled = true,
			preset = {
				header = headers.neovim_alt,
				keys = {
				},
			},
			formats = {
				key = function(item)
					return { { "[", hl = "special" }, { item.key, hl = "key" }, { "]", hl = "special" } }
				end,
			},
			sections = {
				-- { section = "header" },
				headers.getMyHeader(),
				function()
					local v = vim.version()
					return {
						align = "center",
						text = {
							{
								string.format("~ v%d.%d.%d ~\n", v.major, v.minor, v.patch),
								hl = "String",
							},
						},
					}
				end,
				{ hidden = true, icon = " ", key = "f", desc = "find File", action = ":lua Snacks.dashboard.pick('files')" },
				{ hidden = true, icon = " ", key = "n", desc = "new File", action = ":ene | startinsert" },
				{ hidden = true, icon = " ", key = "s", desc = "session", action = ":lua require('mini.sessions').select()" },
				{ hidden = true, icon = " ", key = "b", desc = "browse", action = ":lua require('mini.files').open(vim.uv.cwd(), true)" },
				{ hidden = true, icon = " ", key = "c", desc = "config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
				{ hidden = true, icon = " ", key = "u", desc = "update", action = ":Lazy update" },
				{ hidden = true, icon = " ", key = "q", desc = "quit", action = ":qa" },
				{
					align = 'center',
					padding = 1,
					text = {
						{ ' [n]ew ', hl = 'Label' },
						{ ' [f]iles ', hl = 'DiagnosticInfo' },
						{ ' [b]rowse ', hl = '@constant' },
						{ ' [s]essions ', hl = 'Label' },
						{ ' [c]onfig ', hl = 'Keyword'},
						{ ' [u]pdate ', hl = 'DiagnosticInfo'},
						{ ' [q]uit ', hl = '@error'},
					},
				},
				{ title = "Recent Files", padding = 1 },
				{ section = "recent_files", limit = 9, padding = 1, indent = 2 },
				{ section = "startup" },
			},
		},
		explorer = { enabled = false },
		indent = {
			enabled = true,
			indent = { char = "┊" },
			scope = { char = "┊" },
		},
		input = { enabled = false },
		picker = {
			enabled = true,
			prompt = " > ",
			layout = {
				cycle = true,
				--- Use the default layout or vertical if the window is too narrow
				preset = "default"
				-- preset = function()
				-- 	return vim.o.columns >= 120 and "ivy_split" or "dropdown"
				-- end,
			},
			sources = {
				icons = {layout = "ivy"}
			},
			layouts = {
				default = {
					layout = {
						backdrop = false,
						box = "horizontal",
						width = 0.8,
						min_width = 120,
						height = 0.8,
						{
							box = "vertical",
							border = true,
							title = "{title} {live} {flags}",
							{ win = "input", height = 1, border = "bottom" },
							{ win = "list", border = "none" },
						},
						{ win = "preview", title = "{preview}", border = true, width = 0.5 },
					},
				},
				sidebar = {
					preview = "main",
					layout = {
						backdrop = false,
						width = 40,
						min_width = 40,
						height = 0,
						position = "left",
						border = "none",
						box = "vertical",
						{
							win = "input",
							height = 1,
							border = "bottom",
							title = "{title} {live} {flags}",
							title_pos = "center",
						},
						{ win = "list", border = "none" },
						{ win = "preview", title = "{preview}", height = 0.4, border = "top" },
					},
				},
				select = {
					hidden = { "preview" },
					layout = {
						box = "vertical",
						backdrop = false,
						row = -2,
						width = 0,
						height = 0.4,
						border = "top",
						title = " {title} {live} {flags}",
						title_pos = "center",
						{ win = "input", height = 1, border = "bottom" },
						{
							box = "horizontal",
							{ win = "list", border = "none" },
							{ win = "preview", title = "{preview}", width = 0.6, border = "left" },
						},
					},
				},
				float = {
					hidden = { "preview" },
					layout = {
						backdrop = false,
						width = 0.5,
						min_width = 80,
						max_width = 100,
						height = 0.4,
						min_height = 2,
						box = "vertical",
						border = "horizontal",
						title = "{title}",
						title_pos = "center",
						{ win = "input", height = 1, border = "none" },
						{ win = "list", border = "none" },
						{ win = "preview", title = "{preview}", height = 0.4, border = "top" },
					},
				},
				ivy = {
					preview = "main",
					layout = {
						box = "vertical",
						backdrop = false,
						row = -2,
						width = 0,
						height = 0.4,
						border = "top",
						title = " {title} {live} {flags}",
						title_pos = "center",
						{ win = "input", height = 1, border = "none" },
						{
							box = "horizontal",
							{ win = "list", border = "none" },
							{ win = "preview", title = "{preview}", width = 0.6, border = "left" },
						},
					},
				},
				ivy_split = {
					preview = "main",
					layout = {
						box = "vertical",
						backdrop = false,
						width = 0,
						height = 0.4,
						position = "bottom",
						border = "top",
						title = "{title} {live} {flags}",
						title_pos = "left",
						{ win = "input", height = 1, border = "none" },
						{
							box = "horizontal",
							{ win = "list", border = "none" },
							{ win = "preview", title = "{preview}", width = 0.6, border = "left" },
						},
					},
				}
			}
		},
		styles = {
			lazygit = { backdrop = 100},
		},
		notifier = {
			enabled = true,
			style = "compact",
		},
		quickfile = { enabled = true },
		scope = { enabled = true },
		scroll = { enabled = true },
		statuscolumn = { enabled = false },
		words = { enabled = true },
		terminal = { enabled = true },
	},
}
