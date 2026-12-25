return {
    { -- This helps with ssh tunneling and copying to clipboard
	--'ojroques/vim-oscyank',
    },
    { -- Git plugin
	--'tpope/vim-fugitive',
    },
    { -- Show CSS Colors
	'brenoprata10/nvim-highlight-colors',
	config = function()
	    require('nvim-highlight-colors').setup({})
	end
    },
    {'sitiom/nvim-numbertoggle'},
    {'j-hui/fidget.nvim'},
    {'psliwka/termcolors.nvim'}, -- :TermcolorsShow
    --{'vimpostor/vim-tpipeline'},
}
