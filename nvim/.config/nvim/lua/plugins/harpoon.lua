return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local harpoon = require("harpoon")
        -- Keep edits made in the menu when it closes, without needing :w
        harpoon:setup({ settings = { save_on_toggle = true, sync_on_ui_close = true } })

        vim.keymap.set("n", "<leader>am", function() harpoon:list():add() end, { desc = "harpoon mark" })
        vim.keymap.set("n", "<leader>af", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end, { desc = "harpoon menu" })
        vim.keymap.set("n", "<leader>aj", function() harpoon:list():select(1) end, { desc = "harpoon 1" })
        vim.keymap.set("n", "<leader>ak", function() harpoon:list():select(2) end, { desc = "harpoon 2" })
        vim.keymap.set("n", "<leader>al", function() harpoon:list():select(3) end, { desc = "harpoon 3" })
        vim.keymap.set("n", "<leader>a;", function() harpoon:list():select(4) end, { desc = "harpoon 4" })
    end
}
