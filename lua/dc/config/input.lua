-- Construct reusable `MiniInput.get()` options
local cmdline_opts = { prompt = 'Command', scope = 'editor' }
local mini_input = require("mini.input")
local complete_opts = { precise_history = false }
local complete_handler = function(state, method)
  return mini_input.default_complete(state, method, complete_opts)
end

local view_virtline = mini_input.gen_view.virtual({ style = 'above' })
local view_tabline = mini_input.gen_view.uiline({ style = 'tabline' })
local view_winbar = mini_input.gen_view.uiline({ style = 'winbar' })
local view_float = mini_input.gen_view.floatwin({
	style = 'MM',
	adjust_config = function(_, config)
		config.width = 40
		config.col = math.floor(0.5 *(vim.o.columns - config.width))
		return config
	end
})
local view_handler = function(state)
	-- NOTE: does not support interactive scope change
	local scope, view = state.opts.scope, view_tabline
	if scope == "editor" then view = view_float end
	if scope == 'buffer' or scope == 'window' then view = view_winbar end
	if scope == 'cursor' or scope == 'line' then view = view_virtline end
	return view(state)
end

-- - Highlight using bundled Vim tree-sitter parser and default handler
local highlight_vim = mini_input.gen_highlight.treesitter('vim')
local highlight_cmdline = function(state)
	state = highlight_vim(state) or state
	return mini_input.default_highlight(state) or state
end
cmdline_opts.handlers = { highlight = highlight_cmdline }
-- - Complete as if it is Command line input
cmdline_opts.completion = 'cmdline'

-- Create a mapping for `:`
local input_cmdline = function()
	local cmd = mini_input.get(cmdline_opts)
	if cmd ~= nil then vim.cmd(cmd) end
end
vim.keymap.set('n', ':', input_cmdline)

mini_input.setup({
	handlers = {
		view = view_handler,
		complete = complete_handler
	}
})
