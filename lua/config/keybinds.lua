local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)

vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)

--exit insert mode
vim.keymap.set("i", "<C-d>", "<Esc>", {desc = "Exit insert mode",})

--nvim-tree
keymap("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", opts)

--open terminal
vim.keymap.set("n", "<leader>tf", "<cmd>tabnew | terminal<CR>")

-- horizontal terminal split
vim.keymap.set("n", "<leader>t", function()
  vim.cmd("rightbelow vsplit | terminal")
end)

-- split down
vim.keymap.set("n", "<leader>td", function()
  vim.cmd("below split | terminal")
end)

-- escape terminal and go back to code
vim.keymap.set("t", "<Esc>", function()
  vim.api.nvim_feedkeys(
    vim.api.nvim_replace_termcodes("<C-\\><C-n>", true, false, true),
    "n",
    false
  )

  if #vim.api.nvim_list_tabpages() > 1 then
    vim.cmd("tabprevious")
  else
    vim.cmd("wincmd p")
  end
end)
