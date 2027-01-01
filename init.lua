local function is_raw_tty()
    local term = vim.env.TERM or ""
    if term == "linux" then
        return true
    end
    if term:match("foot") or term:match("xterm") or term:match("kitty") or term:match("alacritty") then
        return false
    end
    if vim.env.TMUX then
        local out = vim.fn.system("tmux display-message -p '#{client_termname}'"):gsub("%s+", "")
        return out == "linux"
    end
    return vim.env.WAYLAND_DISPLAY == nil and vim.env.DISPLAY == nil
end

vim.g.is_tty = is_raw_tty()
vim.opt.termguicolors = not vim.g.is_tty

require('config.options')
require('config.keybinds')
require('config.lazy')
require('config.startup')
require("config.statusline")

vim.cmd.colorscheme("color-schemes")

-- Automatically format C/C++ files on save
local format_group = vim.api.nvim_create_augroup("CppFormatOnSave", {
    clear = true,
})

vim.api.nvim_create_autocmd("BufWritePre", {
    group = format_group,
    pattern = { "*.c", "*.h", "*.cpp", "*.hpp", "*.cc", "*.hh" },
    callback = function()
        vim.lsp.buf.format({
            async = false,
            timeout_ms = 2000,
            filter = function(client)
                return client.name == "clangd"
            end,
        })
    end,
})



