return {
    "folke/flash.nvim",
    opts = {
        modes = { char = { enabled = false } }, -- keep the normal f and t
    },
    keys = {
        { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
    },
}
