-- Format on save without touching code that was already there:
--   new files and files outside git: the whole file
--   files tracked by git: only the lines that differ from the index
local M = {}

local function git(dir, ...)
    local ok, proc = pcall(vim.system, { "git", ... }, { cwd = dir })
    if not ok then return { code = -1 } end
    return proc:wait(2000)
end

-- Returns "all", or a list of { first, last } line ranges, or nil if git failed
local function changed_lines(buf)
    local name = vim.api.nvim_buf_get_name(buf)
    local path = vim.uv.fs_realpath(name)
    if not path or not vim.fs.root(path, ".git") then return "all" end

    local dir, file = vim.fs.dirname(path), vim.fs.basename(path)
    local tracked = git(dir, "ls-files", "--error-unmatch", "--", file)
    if tracked.code == 1 then return "all" end
    local old = git(dir, "show", ":./" .. file)
    if tracked.code ~= 0 or old.code ~= 0 then return nil end

    local new = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), "\n") .. "\n"
    local diff = vim.text.diff or vim.diff
    local ranges = {}
    for _, h in ipairs(diff((old.stdout:gsub("\r\n", "\n")), new, { result_type = "indices" })) do
        if h[4] > 0 then
            table.insert(ranges, { h[3], h[3] + h[4] - 1 })
        end
    end
    return ranges
end

function M.on_save(buf)
    if vim.g.autoformat == false then return end
    local function supports(method)
        return #vim.lsp.get_clients({ bufnr = buf, method = method }) > 0
    end
    if not supports("textDocument/formatting") then return end

    local ranges = changed_lines(buf)
    if ranges == "all" then
        vim.lsp.buf.format({ bufnr = buf })
    elseif ranges and supports("textDocument/rangeFormatting") then
        -- Bottom to top, so the line numbers of the remaining ranges stay valid
        local deadline = vim.uv.now() + 2000
        for i = #ranges, 1, -1 do
            vim.uv.update_time()
            if vim.uv.now() > deadline then break end
            local first, last = unpack(ranges[i])
            local text = vim.api.nvim_buf_get_lines(buf, last - 1, last, false)[1] or ""
            vim.lsp.buf.format({
                bufnr = buf,
                range = { start = { first, 0 }, ["end"] = { last, math.max(#text - 1, 0) } },
            })
        end
    end
end

function M.toggle()
    vim.g.autoformat = vim.g.autoformat == false
    vim.notify("Format on save " .. (vim.g.autoformat and "on" or "off"))
end

return M
