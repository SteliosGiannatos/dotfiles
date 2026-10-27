return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup()

        -- install parsers
        require("nvim-treesitter").install {
            "vimdoc", "vim", "query", "javascript", "typescript", "tsx", "c", "lua", "rust",
            "jsdoc", "bash", "go", "gomod", "gosum", "python", "json", "html", "css",
            "markdown", "markdown_inline",
        }

        -- enable highlighting for all filetypes with a parser
        vim.api.nvim_create_autocmd("FileType", {
            callback = function()
                pcall(vim.treesitter.start)
            end,
        })
    end,
}
