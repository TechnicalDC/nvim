local set = vim.opt

set.mouse       = 'a'            -- Enable mouse
-- UI =========================================================================
set.breakindent    = true       -- Indent wrapped lines to match line start
set.breakindentopt = 'list:-1'  -- Add padding for lists (if 'wrap' is set)
set.colorcolumn    = '+1'       -- Draw column on the right of maximum width
set.cursorline     = true       -- Enable current line highlighting
set.linebreak      = true       -- Wrap lines at 'breakat' (if 'wrap' is set)
set.list           = true       -- Show helpful text indicators
set.number         = true       -- Show line numbers
set.relativenumber = true       -- Show relative line numbers
set.pumheight      = 10         -- Make popup menu smaller
set.ruler          = false      -- Don't show cursor coordinates
set.shortmess      = 'CFOSWaco' -- Disable some built-in completion messages
set.showmode       = false      -- Don't show mode in command line
set.showmatch      = true
set.confirm        = true
set.splitbelow     = true       -- Horizontal splits will be below
set.splitkeep      = 'screen'   -- Reduce scroll during window split
set.splitright     = true       -- Vertical splits will be to the right
set.winborder      = 'rounded'   -- Use border in floating windows
set.wrap           = false      -- Don't visually wrap lines (toggle with \w)
set.cursorlineopt  = 'screenline,number' -- Show cursor line per screen line
set.showtabline    = 0
set.laststatus     = 3
set.wildmenu       = true
set.wildmode       = "longest:full,list:full"
set.wildignore     = "*.o,*.obj,*.bak,*.exe,*.hi,*.dyn_hi,*.dyn_o,*.zip,*.pdf,*.gif,*.png,*.jpg,*.mp4,*mp3"
set.foldenable     = true
set.foldlevel      = 0
set.foldcolumn     = '0'
set.foldmethod     = "marker"
set.foldmarker     = "{{{,}}}"
set.foldexpr       = "v:lua.vim.treesitter.foldexpr()"
set.foldtext       = "v:lua.custom_fold_text()"
-- set.foldtext       = "v:lua.custom_fold_text()"
set.helpheight   = 15
set.showbreak    = "󱞩 "
-- set.statuscolumn = "%s%=%{v:virtnum == 0 ? (v:relnum ? v:relnum : v:lnum) : ''} "
-- set.statuscolumn = " %s%=%l%#LineNr#▕ "

-- Special UI symbols. More is set via 'mini.basics' later.
set.fillchars:append({
	fold      = " ",
	foldinner = " ",
	foldsep   = " ",
	foldopen  = "",
	foldclose = "",
	diff      = "-",
	eob       = " ",
	-- horiz     = '═',
	-- horizup   = '╩',
	-- horizdown = '╦',
	-- vert      = '║',
	-- vertleft  = '╣',
	-- vertright = '╠',
	-- verthoriz = '╬',
})

-- set.listchars = "eol:󱞥"
set.listchars = "eol: "
				 .. ",tab:  "
				 .. ",leadtab:┊ "
				 .. ",nbsp:␣"
				 .. ",lead:·"
				 .. ",leadmultispace:·"
				 .. ",trail: "
				 .. ",extends:>"
				 .. ",precedes:<"

-- Editing ====================================================================
set.clipboard      = "unnamedplus"
set.encoding       = "UTF-8"
set.autoindent    = true    -- Use auto indent
set.expandtab     = false   -- Convert tabs to spaces
set.formatoptions = 'rqnl1j'-- Improve comment editing
set.ignorecase    = true    -- Ignore case during search
set.incsearch     = true    -- Show search matches while typing
set.infercase     = true    -- Infer case in built-in completion
set.shiftwidth    = 3       -- Use this number of spaces for indentation
set.smartcase     = true    -- Respect case if search pattern has upper case
set.smartindent   = true    -- Make indenting smart
set.spelloptions  = 'camel' -- Treat camelCase word parts as separate words
set.tabstop       = 3       -- Show tab as this number of spaces
set.virtualedit   = 'block' -- Allow going past end of line in blockwise mode
set.swapfile       = false
set.spelllang     = "en_us"
set.signcolumn    = "auto:1"
set.conceallevel  = 2
set.concealcursor = 'nc'
set.undofile      = true
-- set.messagesopt 	= "maxheight:50,pager:<CR>,timeout:4000"
set.cmdheight     = 1

-- SHELL {{{
if vim.fn.has("win32") == 1 then
	set.shell = vim.fn.executable "powershell" == 1 and "powershell" or "pwsh"
	set.shellcmdflag = "-NoLogo -ExecutionPolicy RemoteSigned -Command [Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.Encoding]::UTF8;"
	set.shellredir = "-RedirectStandardOutput %s -NoNewWindow -Wait"
	set.shellpipe = "2>&1 | Out-File -Encoding UTF8 %s; exit $LastExitCode"
	set.shellquote = ""
	set.shellxquote = ""
else
	set.shell = "fish"
end
-- }}}

vim.filetype.add({
   pattern = { [".*/hypr/.*%.conf"] = "hyprlang" },
   extension = {
      rasi = "css",
      tex = "tex",
      md = "markdown",
      i = "progress",
      p = "progress",
      cls = "abl",
   }
})

vim.wo.foldmethod = "expr"
vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.treesitter.language.register("abl", "abl")
vim.api.nvim_create_autocmd("FileType", {
    pattern = "abl",
    callback = function(args)
        vim.treesitter.start(args.buf, "abl")
    end,
})

local signs = {
	[vim.diagnostic.severity.INFO]  = 'I',
	[vim.diagnostic.severity.WARN]  = 'W',
	[vim.diagnostic.severity.HINT]  = 'H',
	[vim.diagnostic.severity.ERROR] = 'E',
}
local hl_map = {
	[vim.diagnostic.severity.INFO]  = 'StatusLineInfo',
	[vim.diagnostic.severity.WARN]  = 'StatusLineWarn',
	[vim.diagnostic.severity.HINT]  = 'StatusLineHint',
	[vim.diagnostic.severity.ERROR] = 'StatusLineError',
}

vim.diagnostic.config({
	float = {
		header = "Diagnostics:"
	},
	underline = true,
	severity_sort = true,
	virtual_text = false,
	-- virtual_text = { prefix = "", suffix = "" },
	virtual_lines = {
		current_line = true,
		format = function (diagnostic)
			return " " .. diagnostic.message .. "  "
		end
	},
	-- signs = {
	--    text = {
	--       [vim.diagnostic.severity.INFO]  = '',
	--       [vim.diagnostic.severity.WARN]  = '',
	--       [vim.diagnostic.severity.HINT]  = '󰌵',
	--       [vim.diagnostic.severity.ERROR] = '',
	--    }
	-- }
	status = {
		format = function(counts)
			local items = {}
			for level, _ in ipairs(vim.diagnostic.severity) do
				local count = counts[level] or 0
				if count > 0 then
					table.insert(items, ("%s:%s"):format(signs[level], count))
				end
			end
			return table.concat(items, " ")
		end
	}
})

-- CUSTOM FOLD TEXT {{{
local function get_line_highlights(buf, row)
    local line = vim.api.nvim_buf_get_lines(
        buf,
        row,
        row + 1,
        false
    )[1]

    local chunks = {}
    local current_hl
    local current_text = ""

    for col = 0, #line - 1 do
        local captures = vim.treesitter.get_captures_at_pos(
            buf,
            row,
            col
        )

        local hl = "Normal"

        if #captures > 0 then
            hl = "@" .. captures[#captures].capture
        end

        local char = line:sub(col + 1, col + 1)

        if hl == current_hl then
            current_text = current_text .. char
        else
            if current_text ~= "" then
                chunks[#chunks + 1] = {
                    current_text,
                    current_hl,
                }
            end

            current_text = char
            current_hl = hl
        end
    end

    if current_text ~= "" then
        chunks[#chunks + 1] = {
            current_text,
            current_hl,
        }
    end

    return chunks
end
function _G.custom_fold_text()
	local chunks = get_line_highlights(0, vim.v.foldstart - 1)

	table.insert(chunks, {
		("  [%d lines]"):format(
			vim.v.foldend - vim.v.foldstart + 1
		),
		"Comment",
	})

	return chunks
end
-- }}}
