-- Define colors for each mode (gui for foot, cterm for raw TTY)
local mode_colors = {
    n = { label = "NORMAL",  hl = "StatusModeNormal",  gui = { fg = "#1e1e2e", bg = "#89b4fa", bold = true }, cterm = { ctermfg = "Black", ctermbg = "Blue", bold = true } },
    i = { label = "INSERT",  hl = "StatusModeInsert",  gui = { fg = "#1e1e2e", bg = "#a6e3a1", bold = true }, cterm = { ctermfg = "Black", ctermbg = "Green", bold = true } },
    v = { label = "VISUAL",  hl = "StatusModeVisual",  gui = { fg = "#1e1e2e", bg = "#cba6f7", bold = true }, cterm = { ctermfg = "Black", ctermbg = "Magenta", bold = true } },
    V = { label = "V-LINE",  hl = "StatusModeVisual",  gui = { fg = "#1e1e2e", bg = "#cba6f7", bold = true }, cterm = { ctermfg = "Black", ctermbg = "Magenta", bold = true } },
    ["\22"] = { label = "V-BLOCK", hl = "StatusModeVisual", gui = { fg = "#1e1e2e", bg = "#cba6f7", bold = true }, cterm = { ctermfg = "Black", ctermbg = "Magenta", bold = true } },
    c = { label = "COMMAND", hl = "StatusModeCommand", gui = { fg = "#1e1e2e", bg = "#f9e2af", bold = true }, cterm = { ctermfg = "Black", ctermbg = "Yellow", bold = true } },
    R = { label = "REPLACE", hl = "StatusModeReplace", gui = { fg = "#1e1e2e", bg = "#f38ba8", bold = true }, cterm = { ctermfg = "Black", ctermbg = "Red", bold = true } },
}

local function set_mode_highlights()
    -- Main statusline background black, text white (for both foot and raw TTY)
    vim.api.nvim_set_hl(0, "StatusLine",   { fg = "#ffffff", bg = "#000000", ctermfg = "White", ctermbg = "Black" })
    vim.api.nvim_set_hl(0, "StatusLineNC", { fg = "#ffffff", bg = "#000000", ctermfg = "White", ctermbg = "Black" })

    for _, m in pairs(mode_colors) do
        local opts = vim.tbl_extend("force", m.gui, m.cterm)
        vim.api.nvim_set_hl(0, m.hl, opts)
    end
end

-- Apply now, and re-apply if the colorscheme reloads
set_mode_highlights()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_mode_highlights })

function _G.my_statusline()
    if vim.bo.filetype == "NvimTree" then
        return " Files "
    end
    local m = mode_colors[vim.fn.mode()] or { label = vim.fn.mode(), hl = "StatusLine" }
    local file = vim.fn.expand("%:t")
    if file == "" then file = "[No Name]" end
    local modified = vim.bo.modified and " [+]" or ""
    local ft = vim.bo.filetype ~= "" and vim.bo.filetype or "plain"

    return string.format(
        "%%#%s# %s %%#StatusLine# %s%s %%= %s | %%l/%%L ",
        m.hl,
        m.label,
        file,
        modified,
        ft
    )
end

vim.opt.laststatus = 3
vim.opt.statusline = "%!v:lua.my_statusline()"
