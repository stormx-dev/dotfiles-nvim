return {
  {
    "williamboman/mason.nvim",
    opts = {},
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = {
      "williamboman/mason.nvim",
    },
    opts = {
      ensure_installed = { "clangd" },
    },
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = vim.lsp.protocol.make_client_capabilities()

      capabilities = require("cmp_nvim_lsp").default_capabilities(capabilities)

      vim.lsp.config("clangd", {
        capabilities = capabilities,
      })

      vim.lsp.enable("clangd")

      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local client = vim.lsp.get_client_by_id(args.data.client_id)

	  if client then
	    print(client.name .. " attached")
	  end
        end,
      })
    end,
  },
}
