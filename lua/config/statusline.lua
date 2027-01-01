local function mode_name()
    local modes = {
        n = "NORMAL",
        i = "INSERT",
        v = "VISUAL",
        V = "V-LINE",
        ["\22"] = "V-BLOCK",
        c = "COMMAND",
        R = "REPLACE",
    }
    return modes[vim.fn.mode()] or vim.fn.mode()
end

-- Expose the function globally so %!v:lua can call it
function _G.my_statusline()
    local mode = mode_name()
    local file = vim.fn.expand("%:t")
    if file == "" then file = "[No Name]" end
    local modified = vim.bo.modified and " [+]" or ""
    local ft = vim.bo.filetype ~= "" and vim.bo.filetype or "plain"

    return string.format(
        " %s | %s%s %%= %s | %%l:%%c ",
        mode,
        file,
        modified,
        ft
    )
end

vim.opt.statusline = "%!v:lua.my_statusline()"
