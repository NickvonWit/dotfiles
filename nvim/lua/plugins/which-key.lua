return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        spec = {
            { "<leader>c", group = "Code" },
            { "<leader>f", group = "Find / format" },
            { "<leader>g", group = "Git" },
            { "<leader>h", group = "Harpoon" },
            { "<leader>n", group = "Next" },
            { "<leader>p", group = "Previous" },
            { "<leader>t", group = "Toggle" },
        }
    },
    keys = {
        {
            "<leader>?",
            function()
                require("which-key").show({ global = false })
            end,
            desc = "Which-key?",
        },
    },
}
