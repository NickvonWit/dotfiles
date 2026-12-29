local function select(query)
    return function()
        require("nvim-treesitter-textobjects.select").select_textobject(query, "textobjects")
    end
end

local function move(fn)
    return function()
        require("nvim-treesitter-textobjects.move")[fn]("@function.outer", "textobjects")
    end
end

local function swap(fn)
    return function()
        require("nvim-treesitter-textobjects.swap")[fn]("@parameter.inner")
    end
end

local xo, nxo = { "x", "o" }, { "n", "x", "o" }

return {
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        opts = {
            select = { lookahead = true },
            move = { set_jumps = true },
        },
        keys = {
            { "af",         select("@function.outer"),   mode = xo,                               desc = "a function" },
            { "if",         select("@function.inner"),   mode = xo,                               desc = "inner function" },
            { "ac",         select("@class.outer"),      mode = xo,                               desc = "a class" },
            { "ic",         select("@class.inner"),      mode = xo,                               desc = "inner class" },
            { "aa",         select("@parameter.outer"),  mode = xo,                               desc = "an argument" },
            { "ia",         select("@parameter.inner"),  mode = xo,                               desc = "inner argument" },
            { "<leader>nf", move("goto_next_start"),     mode = nxo,                              desc = "Goto next function" },
            { "<leader>pf", move("goto_previous_start"), mode = nxo,                              desc = "Goto previous function" },
            { "<leader>sn", swap("swap_next"),           desc = "[S]wap argument with [n]ext" },
            { "<leader>sp", swap("swap_previous"),       desc = "[S]wap argument with [p]revious" },
        },
    },
    {
        "nvim-treesitter/nvim-treesitter-context",
        event = "BufReadPost",
        opts = { max_lines = 4 },
    },
}
