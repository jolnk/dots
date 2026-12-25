local function enable_transparency()
	vim.api.nvim_set_hl(0, "Normal", { bg = "None" })
end

return {
	{
		"RRethy/base16-nvim",
		priority = 1000,

        config = function()
            vim.opt.background = "dark"
			vim.cmd.colorscheme("base16-black-metal-burzum")			
            --enable_transparency()             -- comment/uncomment this line toggles transparency
		end,
	},
}
