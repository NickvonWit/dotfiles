return {
    {
        "max397574/better-escape.nvim",
        config = function()
            require("better_escape").setup({
                mappings = {
                    -- In terminals like lazygit, j and k move around
                    t = { j = { k = false } },
                },
            })
        end,
    }
}
