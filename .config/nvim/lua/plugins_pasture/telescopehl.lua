return {
	"nvim-telescope/telescope.nvim", tag = "0.1.8",
	dependencies = { "nvim-lua/plenary.nvim" },

	keys = {
		{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
		{ "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },

		{ "<leader><space>", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
		{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
		{ "<leader>b", "<cmd>Telescope buffers<cr>", desc = "Buffers" },

		{ "<leader>fm", "<cmd>Telescope marks<cr>", desc = "Marks" },
		{ "<leader>fc", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Grep current file" },

		{ "<leader>ld", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
		{ "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Search symbols" },
		{ "<leader>:", "<cmd>Telescope command_history<cr>", desc = "Command history" },

		--   +

		{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Telescope live grep" },
		{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Telescope help tags" },

		--   +

		{ "<leader>fq", "<cmd>Telescope quickfix<cr>", desc = "Quickfix list" },
	},

	config = function()
		local builtin = require("telescope.builtin")
		local actions = require("telescope.actions")

		require("telescope").setup({
			defaults = {
				mappings = {
					i = {
						["<Esc>"] = actions.close,
						["<C-j>"] = actions.cycle_history_next,
						["<C-k>"] = actions.cycle_history_prev,
					},
				},
			},
		})
	end,
}
