return {
    'lewis6991/gitsigns.nvim',
    event = { "BufReadPre", "BufNewFile" },
    keys = {
        { "<leader>pg", "<cmd>Gitsigns preview_hunk<CR>", desc = "Preview git hunk" },
    },
    opts = {},
}
