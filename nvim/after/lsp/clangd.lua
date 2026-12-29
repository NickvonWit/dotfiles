return {
    cmd = {
        'clangd',
        '--clang-tidy',
        '--background-index',
        '--offset-encoding=utf-8',
        '--fallback-style=Google',
    },

    filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
    offsetEncoding = { 'utf-8', 'utf-16' },

    root_markers = {
        -- Earlier entries win, names in the same group count equally
        { '.clangd', 'compile_commands.json', 'compile_flags.txt' },
        { 'build',   '.git' },
        'Makefile',
    },

    capabilities = {
        textDocument = {
            completion = {
                editsNearCursor = true,
            },
        },
    },
}
