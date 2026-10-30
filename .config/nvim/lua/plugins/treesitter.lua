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

        -- enable highlighting and indentation for all filetypes with a parser
        vim.api.nvim_create_autocmd("FileType", {
            callback = function()
                if pcall(vim.treesitter.start) then
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
