-- diagnostic display on the right, comment the whole thing to disable.
vim.diagnostic.config({
	virtual_text = {
        current_line = true,
    },
	float = {
		border = "rounded",
		source = "if_many",
	},
})

-- show diagnostics
vim.keymap.set("n", "gl", vim.diagnostic.open_float)

-- rename symbol
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename)

-- diagnostic display only on current line, comment the whole thing to disable.
vim.api.nvim_create_autocmd("CursorHold", {
	callback = function()
		vim.diagnostic.open_float(nil, {
			focusable = false,
			border = "rounded",
			source = "if_many",
		})
	end,
})
--[[
-- symbol highlighting
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)

		if client and client:supports_method("textDocument/documentHighlight") then
			local group = vim.api.nvim_create_augroup("lsp-highlight", {})

			vim.api.nvim_create_autocmd("CursorHold", {
				buffer = args.buf,
				group = group,
				callback = vim.lsp.buf.document_highlight,
			})

			vim.api.nvim_create_autocmd("CursorMoved", {
				buffer = args.buf,
				group = group,
				callback = vim.lsp.buf.clear_references,
			})
		end
	end,
})
]]

--lsp
return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },

  {
    "neovim/nvim-lspconfig",
  },

  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "clangd",
        "basedpyright",
      },

  -- Todo LSP instalado pelo Mason é habilitado
  -- automaticamente pelo vim.lsp.enable().
  automatic_enable = true,

    },
  },
}

