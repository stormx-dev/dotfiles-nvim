require('config.options')
require('config.keybinds')
require('config.lazy')
require('config.startup')
require("config.statusline")

if vim.env.TERM == "linux" then
    vim.opt.termguicolors = false
    vim.cmd.colorscheme("default") -- or "retrobox", "desert", "elflord"
else
    vim.opt.termguicolors = true
end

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



