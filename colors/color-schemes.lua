vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
end

vim.g.colors_name = "color-schemes"

local set = vim.api.nvim_set_hl
local is_tty = vim.env.TERM == "linux"

-- Palette matching your foot.ini [colors-dark]
local c = {
    bg      = "#000000",
    fg      = "#f4a261",
    black   = "#45475a",
    gray    = "#585b70",
    red     = "#f38ba8",
    green   = "#a6e3a1",
    yellow  = "#f9e2af",
    blue    = "#89b4fa",
    magenta = "#cba6f7",
    cyan    = "#94e2d5",
    white   = "#bac2de",
    bwhite  = "#a6adc8",
}

local normal_bg = is_tty and c.bg or "none"

-- Core UI
set(0, "Normal",       { fg = c.fg,      bg = normal_bg, ctermfg = 7,  ctermbg = 0 })
set(0, "NormalFloat",  { fg = c.fg,      bg = normal_bg, ctermfg = 7,  ctermbg = 0 })
set(0, "LineNr",       { fg = c.gray,    bg = normal_bg, ctermfg = 8,  ctermbg = 0 })
set(0, "CursorLine",   { bg = "#111111",                 ctermbg = 0 })
set(0, "CursorLineNr", { fg = c.yellow,  bold = true,    ctermfg = 3,  bold = true })
set(0, "Visual",       { bg = c.black,                   ctermbg = 8,  ctermfg = 15 })
set(0, "StatusLine",   { fg = c.bg,      bg = c.fg,      ctermfg = 0,  ctermbg = 7 })
set(0, "StatusLineNC", { fg = c.gray,    bg = normal_bg, ctermfg = 8,  ctermbg = 0 })
set(0, "Search",       { fg = c.bg,      bg = c.yellow,  ctermfg = 0,  ctermbg = 3 })
set(0, "ErrorMsg",     { fg = c.red,     bold = true,    ctermfg = 1,  bold = true })

-- Syntax
set(0, "Comment",      { fg = c.gray,    italic = true,  ctermfg = 8 })
set(0, "Constant",     { fg = c.yellow,                  ctermfg = 3 })
set(0, "String",       { fg = c.green,                   ctermfg = 2 })
set(0, "Identifier",   { fg = c.cyan,                    ctermfg = 6 })
set(0, "Function",     { fg = c.blue,                    ctermfg = 4 })
set(0, "Statement",    { fg = c.magenta,                 ctermfg = 5 })
set(0, "Keyword",      { fg = c.magenta,                 ctermfg = 5 })
set(0, "Type",         { fg = c.yellow,                  ctermfg = 3 })
set(0, "Special",      { fg = c.red,                     ctermfg = 1 })
set(0, "Delimiter",    { fg = c.white,                   ctermfg = 15 })

-- Treesitter links
set(0, "@comment",     { link = "Comment" })
set(0, "@string",      { link = "String" })
set(0, "@function",    { link = "Function" })
set(0, "@keyword",     { link = "Keyword" })
set(0, "@type",        { link = "Type" })
set(0, "@variable",    { fg = c.white,   ctermfg = 15 })
