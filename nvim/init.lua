require("user")

-- Only servers that are installed on this machine get enabled
local servers = {
    clangd = "clangd",
    pyright = "pyright-langserver",
    ruff = "ruff",
    bashls = "bash-language-server", -- uses shfmt and shellcheck if installed
    lua_ls = "lua-language-server",
    rust_analyzer = "rust-analyzer",
    texlab = "texlab",
    astro = "astro-ls",
    cssls = "vscode-css-language-server",
    html = "vscode-html-language-server",
    tailwindcss = "tailwindcss-language-server",
}

for name, cmd in pairs(servers) do
    if vim.fn.executable(cmd) == 1 then
        vim.lsp.enable(name)
    end
end
