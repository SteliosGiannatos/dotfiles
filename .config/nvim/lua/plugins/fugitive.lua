return {
    'tpope/vim-fugitive',
    cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gread", "Gwrite", "Ggrep", "GMove", "GDelete", "GBrowse", "Gedit" },
    keys = {
        { "<leader>gs", vim.cmd.Git, desc = "Git status (fugitive)" },
    },
}
