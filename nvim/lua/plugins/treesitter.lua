-- Neovim ships parsers for c, lua, markdown, vim and vimdoc.
-- The rest are compiled here, which needs the tree-sitter CLI and a C compiler.
-- Without the CLI, those languages use the normal regex highlighting.
local parsers = {
    "bash", "c", "cmake", "cpp", "cuda", "fortran", "julia", "lua", "make",
    "markdown", "markdown_inline", "meson", "python", "vim", "vimdoc", "yaml",
}

local max_filesize = 100 * 1024

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    -- As a string, lazy.nvim loads the plugin before running the command
    build = vim.fn.executable("tree-sitter") == 1 and ":TSUpdate" or false,
    config = function()
        if vim.fn.executable("tree-sitter") == 1 then
            require("nvim-treesitter").install(parsers)
        end

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
            callback = function(args)
                local stats = vim.uv.fs_stat(vim.api.nvim_buf_get_name(args.buf))
                if stats and stats.size > max_filesize then
                    return
                end
                -- Fails when there is no parser, then regex highlighting stays on
                pcall(vim.treesitter.start, args.buf)
            end,
        })
    end,
}
