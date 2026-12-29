return {
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            -- Clusters use what is in PATH, e.g. clangd from a module
            ensure_installed = vim.fn.has("mac") == 1 and { "clangd", "pyright", "ruff", "lua_ls", "bashls" } or {},
            automatic_enable = false, -- servers are listed in init.lua
        },
        dependencies = {
            {
                "mason-org/mason.nvim",
                opts = {
                    ui = {
                        border = "rounded",
                    }
                }
            },
            "neovim/nvim-lspconfig",
            { "j-hui/fidget.nvim", opts = {} },
            {
                "hedyhli/outline.nvim",
                lazy = true,
                cmd = { "Outline" },
                opts = {
                    -- Your setup opts here
                },
            },
        },
    }
}
