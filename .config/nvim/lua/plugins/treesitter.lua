return {
	"nvim-treesitter/nvim-treesitter",
    --commit = "4c7509e7b06cea99065e8d4a20d30e6a2e5cd924";  -- enables old version, make sure, local configs = require("nvim-treesitter.config") to local configs = require("nvim-treesitter.configs")
	build = ":TSUpdate",

	config = function()
		local configs = require("nvim-treesitter.config")

		configs.setup({
			ensure_installed = { "c", "lua", "vim", "vimdoc", "rust", "go", "cpp", "javascript", "html" },

			sync_install = false,
			--auto_install = false,

			highlight = { enable = true },
			indent = { enable = true },
			autotag = { enable = true },
		})
	end,
}








-- if not using the old version do:     brew install tree-sitter-cli


-- :checkhealth nvim-treesitter
-- :InspectTree 
-- :Inspect
