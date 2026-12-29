-- Basic setting
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.background = "light"
vim.opt.termguicolors = true

-- Indentation
vim.opt.expandtab = true   -- Convert tabs to spaces
vim.opt.tabstop = 4        -- Insert 2 spaces for a tab
vim.opt.softtabstop = 4    -- Number of spaces tabs count for while editing
vim.opt.shiftwidth = 4     -- Number of spaces for autoindent
vim.opt.smartindent = true -- Make indenting smart
vim.opt.autoindent = true  -- Copy indent from current line when starting a new line
vim.opt.breakindent = true -- Indent wrapped lines

-- Line numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 2    -- Set number column width
vim.opt.signcolumn = "yes" -- Always show the signcolumn

-- File handling
vim.opt.swapfile = false
vim.opt.backup = false      -- Don't create backup files
vim.opt.undofile = true     -- Enable persistent undo
vim.opt.writebackup = false -- Don't write backup files

-- Search
vim.opt.hlsearch = true   -- Highlight search results
vim.opt.ignorecase = true -- Ignore case when searching
vim.opt.smartcase = true  -- Override ignorecase if search pattern has uppercase
vim.opt.incsearch = true  -- Show search matches as you type

-- UI config
vim.opt.termguicolors = true -- Enable 24-bit RGB colors
vim.opt.showmode = false     -- Don't show mode in command line
vim.opt.scrolloff = 8        -- Minimum number of lines to keep above and below cursor
vim.opt.sidescrolloff = 8    -- Minimum number of columns to keep left and right of cursor
vim.opt.wrap = false         -- Display long lines as just one line
vim.opt.cursorline = true    -- Highlight the current line

-- UI fold config
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.opt.foldcolumn = '0'
vim.opt.foldnestmax = 5
vim.opt.foldtext = ""

-- Quality of life improvements
vim.opt.mouse = "a"      -- Enable mouse in all modes
vim.opt.updatetime = 250 -- Reduce update time to make vim feel nicer
-- vim.opt.colorcolumn = "80" -- Place bar to encourage good line length

-- Clipboard
vim.opt.clipboard = 'unnamedplus' -- Use system clipboard

-- Over SSH, yanks go to the local machine through the terminal (OSC 52).
-- p uses the last yank, because reading the local clipboard is slow or blocked.
-- To paste from the local machine, use the paste key of the terminal.
if vim.env.SSH_TTY or vim.env.SSH_CONNECTION then
    local osc52 = require("vim.ui.clipboard.osc52")
    local last = { { "" }, "v" }
    local function copy(reg)
        return function(lines, regtype)
            last = { lines, regtype }
            osc52.copy(reg)(lines)
        end
    end
    local function paste() return last end
    vim.g.clipboard = {
        name = "OSC 52",
        copy = { ["+"] = copy("+"), ["*"] = copy("*") },
        paste = { ["+"] = paste, ["*"] = paste },
    }
end

-- Formatting on save
vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("AutoFormat", { clear = true }),
    callback = function(args) require("user.format").on_save(args.buf) end,
})

-- Diagnostic Config
vim.diagnostic.config {
    severity_sort = true,
    virtual_text = { current_line = false }, -- the current line uses virtual_lines
    virtual_lines = { current_line = true },

    float = { border = 'rounded', source = 'if_many' },
    underline = { severity = vim.diagnostic.severity.ERROR },

    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = '󰅚 ',
            [vim.diagnostic.severity.WARN] = '󰀪 ',
            [vim.diagnostic.severity.INFO] = '󰋽 ',
            [vim.diagnostic.severity.HINT] = '󰌶 ',
        },
    },
}
