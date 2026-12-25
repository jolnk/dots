return {
    "jbyuki/venn.nvim",

    config = function()
        -- venn.nvim: enable or disable keymappings
        function _G.Toggle_venn()
            local venn_enabled = vim.inspect(vim.b.venn_enabled)
            if venn_enabled == "nil" then
                vim.b.venn_enabled = true
                vim.cmd[[setlocal ve=all]]
                -- draw a line on HJKL keystokes
                vim.api.nvim_buf_set_keymap(0, "n", "J", "<C-v>j:VBox<CR>", {noremap = true})
                vim.api.nvim_buf_set_keymap(0, "n", "K", "<C-v>k:VBox<CR>", {noremap = true})
                vim.api.nvim_buf_set_keymap(0, "n", "L", "<C-v>l:VBox<CR>", {noremap = true})
                vim.api.nvim_buf_set_keymap(0, "n", "H", "<C-v>h:VBox<CR>", {noremap = true})
                -- draw a box by pressing "f" with visual selection
                vim.api.nvim_buf_set_keymap(0, "v", "f", ":VBox<CR>", {noremap = true})
            else
                vim.cmd[[setlocal ve=]]
                vim.api.nvim_buf_del_keymap(0, "n", "J")
                vim.api.nvim_buf_del_keymap(0, "n", "K")
                vim.api.nvim_buf_del_keymap(0, "n", "L")
                vim.api.nvim_buf_del_keymap(0, "n", "H")
                vim.api.nvim_buf_del_keymap(0, "v", "f")
                vim.b.venn_enabled = nil
            end
        end

        -- toggle keymappings for venn using <leader>v
        -- vim.api.nvim_set_keymap('n', '<leader>v', ":lua Toggle_venn()<CR>", { noremap = true})

        vim.keymap.set('n', '<leader>v', ":lua Toggle_venn()<CR>", { noremap = true})
    end,
}




-- without the keybinds: 
-- insert mode, add some lines with ENTER, and then ESC, manually type :set ve=all to move around.
-- ctrl-v then move cursor with hjkl, the selected area will become a box after typing :VBox
-- you cant draw lines faster using shortcuts.

-- with the keybinds:
-- insert mode, add some lines with ENTER and then ESC, press space-v.
-- draw lines with shift-j(h-j-k-l)
-- ctrlv then move cursor with hjkl, the selected area will become a box after pressing f.
