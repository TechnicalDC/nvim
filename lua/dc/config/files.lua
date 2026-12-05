local autocmd = vim.api.nvim_create_autocmd
local show_dotfiles = true
local filter_show = function(fs_entry) return true end

-- FUNCTIONS {{{
local nmap = function(lhs, rhs, desc)
	-- See `:h vim.keymap.set()`
	vim.keymap.set('n', lhs, rhs, { desc = desc })
end

local filter_hide = function(fs_entry)
	return not vim.startswith(fs_entry.name, '.')
end

local toggle_dotfiles = function()
	show_dotfiles = not show_dotfiles
	local new_filter = show_dotfiles and filter_show or filter_hide
	MiniFiles.refresh({ content = { filter = new_filter } })
end

local map_split = function(buf_id, lhs, direction)
	local rhs = function()
		-- Make new window and set it as target
		local cur_target = MiniFiles.get_explorer_state().target_window
		local new_target = vim.api.nvim_win_call(cur_target, function()
			vim.cmd(direction .. ' split')
			return vim.api.nvim_get_current_win()
		end)

		MiniFiles.set_target_window(new_target)

		-- This intentionally doesn't act on file under cursor in favor of
		-- explicit "go in" action (`l` / `L`). To immediately open file,
		-- add appropriate `MiniFiles.go_in()` call instead of this comment.
		MiniFiles.go_in({ close_on_file = true })
	end

	-- Adding `desc` will result into `show_help` entries
	local desc = 'Split ' .. direction
	vim.keymap.set('n', lhs, rhs, { buffer = buf_id, desc = desc })
end
-- }}}

local config = {
	options = { use_as_default_explorer = false, },
	-- Module mappings created only inside explorer.
	-- Use `''` (empty string) to not create one.
	mappings = {
		close       = 'q',
		go_in       = 'l',
		go_in_plus  = '<CR>',
		go_out      = 'h',
		go_out_plus = 'H',
		mark_goto   = "'",
		mark_set    = 'm',
		reset       = '<BS>',
		reveal_cwd  = '@',
		show_help   = 'g?',
		synchronize = 's',
		trim_left   = '<',
		trim_right  = '>',
	},
	windows = {
		-- Maximum number of windows to show side by side
		-- max_number = 4,
		-- Whether to show preview of file/directory under cursor
		preview = true,
		-- Width of focused window
		width_focus = 40,
		-- Width of non-focused window
		width_nofocus = 30,
		-- Width of preview window
		width_preview = 40
	},
}

require('mini.files').setup(config)

autocmd('User', {
	pattern = 'MiniFilesBufferCreate',
	callback = function(args)
		local buf_id = args.data.buf_id
		-- Tweak left-hand side of mapping to your liking
		vim.keymap.set('n', 'g.', toggle_dotfiles, { buffer = buf_id })

		-- Tweak keys to your liking
		map_split(buf_id, '<C-s>', 'belowright horizontal')
		map_split(buf_id, '<C-v>', 'belowright vertical')
		map_split(buf_id, '<C-t>', 'tab')
	end
})


autocmd('User', {
	pattern = 'MiniFilesWindowUpdate',
	callback = function(args)
		local config = vim.api.nvim_win_get_config(args.data.win_id)

		vim.wo[args.data.win_id].number = false
		vim.wo[args.data.win_id].relativenumber = false

		config.title_pos = "center"

		vim.api.nvim_win_set_config(args.data.win_id, config)
	end,
})

local set_mark = function(id, path, desc)
	MiniFiles.set_bookmark(id, path, { desc = desc })
end
vim.api.nvim_create_autocmd('User', {
	pattern = 'MiniFilesExplorerOpen',
	callback = function()
		set_mark('c', vim.fn.stdpath('config'), 'Config') -- path
		set_mark('w', vim.fn.getcwd, 'Working directory') -- callable
		set_mark('~', '~', 'Home directory')
	end,
})

nmap( "<leader>of", function() require("mini.files").open(vim.uv.cwd(), true) end, "Open mini.files (cwd)" )
nmap( "<leader>oF", function() require("mini.files").open(vim.api.nvim_buf_get_name(0), true) end, "Open mini.files (Directory of Current File)" )
