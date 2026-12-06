-- jump to the Nth harpooned file and center it
local function select(n)
    return function()
        require("harpoon"):list():select(n)
        vim.cmd("normal! zz")
    end
end

return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
        { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon add file" },
        { "<leader>e", function()
            local harpoon = require("harpoon")
            harpoon.ui:toggle_quick_menu(harpoon:list())
        end, desc = "Harpoon menu" },
        { "<C-h>", select(1), desc = "Harpoon file 1" },
        { "<C-j>", select(2), desc = "Harpoon file 2" },
        { "<C-k>", select(3), desc = "Harpoon file 3" },
        { "<C-l>", select(4), desc = "Harpoon file 4" },
    },
    config = function()
        require("harpoon"):setup({
            settings = {
                save_on_toggle = true,
            },
        })
    end,
}
