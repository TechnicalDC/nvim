local config = require("dc.config")
local modes = setmetatable({
	['n']  = {'NORMAL',     'N', 'Error'},
	['no'] = {'N·OPERATOR', 'N', 'StatuslineMode'},
	['v']  = {'VISUAL',     'V', 'StatuslineMode'},
	['V']  = {'V·LINE',     'V', 'StatuslineMode'},
	['']   = {'V·BLOCK',    'V', 'StatuslineMode'},
	[''] = {'V·BLOCK',    'V', 'StatuslineMode'},
	['s']  = {'SELECT',     'S', 'StatuslineMode'},
	['S']  = {'S·LINE',     'S', 'StatuslineMode'},
	[''] = {'S·BLOCK',    'S', 'StatuslineMode'},
	['i']  = {'INSERT',     'I', 'StatuslineMode'},
	['ic'] = {'INSERT',     'I', 'StatuslineMode'},
	['R']  = {'REPLACE',    'R', 'StatuslineMode'},
	['Rv'] = {'V·REPLACE',  'R', 'StatuslineMode'},
	['c']  = {'COMMAND',    'C', 'StatuslineMode'},
	['!']  = {'SHELL',      'S', 'StatuslineMode'},
	['t']  = {'TERMINAL',   'T', 'StatuslineMode'},
	['cv'] = {'VIM·EX',     'E', 'StatuslineMode'},
	['ce'] = {'EX',         'E', 'StatuslineMode'},
	['r']  = {'PROMPT',     'P', 'StatuslineMode'},
	['rm'] = {'MORE',       'M', 'StatuslineMode'},
	['r?'] = {'CONFIRM',    'C', 'StatuslineMode'},
}, {
	-- By default return 'Unknown' but this shouldn't be needed
	__index = function()
		return   { 'UNKNOWN',  'U', 'StatuslineMode' }
	end,
})

local apply_style = function(icon,text,hl)
	hl = "StatusLineIcon"
	text = text ~= "" and " " .. text .. " " or ""
	return "%#" .. hl .. "# " .. icon .. " %#StatusLineComponent#" .. text .. "%#StatusLine#"
end

local exclude_statusline = function()
	if vim.tbl_contains(config.statusline.exclude_filetype, vim.bo.filetype) then
		return true
	end
	return false
end

local get_current_mode = function()
	local short_form = true
	local current_mode = vim.api.nvim_get_mode().mode
	local mode = string.format('%s', short_form and modes[current_mode][2] or modes[current_mode][1])
	-- local hl = string.format('%s', modes[current_mode][3])
	return apply_style(mode, vim.fn.expand("%:t"), "")
end

local get_location = function ()
	if exclude_statusline() then
		return ""
	end
	return apply_style("L", "%-3.(%l/%L", "")
end

local get_diagnotics = function ()
	return vim.diagnostic.status() ~= "" and
			 apply_style("D", vim.diagnostic.status(), "") .. " " or ""
end

-- local org_statusline = function ()
-- 	local text = require("org").statusline(),
-- 	return text ~= "" and
-- 			 apply_style("C", text, "") .. " " or ""
-- end

function _G.setup_statusline()
	return table.concat {
		get_current_mode(),
		-- get_filename(),
		" ",
		apply_style("F", vim.bo.filetype ~= "" and vim.bo.filetype or "Unknown", ""),
		" %<",
		"%=",
		require("org.extensions.pomodoro").statusline(),
		" ",
		require("org").statusline(),
		" ",
		get_diagnotics(),
		" ",
		get_location(),
	}
end

vim.opt.statusline = "%{%v:lua.setup_statusline()%}"
