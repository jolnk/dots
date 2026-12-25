return {
    "nvim-telescope/telescope.nvim", -- tag = "0.1.8",
    dependencies = { "nvim-lua/plenary.nvim" },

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

		vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
		vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "Recent files" })

		vim.keymap.set("n", "<leader><space>", builtin.buffers, { desc = "Buffers" })
		vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
		vim.keymap.set("n", "<leader>b", builtin.buffers, { desc = "Buffers" })

		vim.keymap.set("n", "<leader>fm", builtin.marks, { desc = "Marks" })
		vim.keymap.set("n", "<leader>fc", builtin.current_buffer_fuzzy_find, { desc = "Grep current file" })

		vim.keymap.set("n", "<leader>ld", builtin.diagnostics, { desc = "Diagnostics" })
		vim.keymap.set("n", "<leader>ls", builtin.lsp_document_symbols, { desc = "Search symbols" })
		
        vim.keymap.set("n", "<leader>:", builtin.command_history, { desc = "Command history" })

        --   +

        vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
        vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
        
        --   +
        vim.keymap.set("n", "<leader>fq", builtin.quickfix, { desc = "Quickfix list" })        
	end,
}
