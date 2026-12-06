return {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
        'nvim-lua/plenary.nvim',
        -- optional but recommended
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    cmd = "Telescope",
    keys = {
        { '<leader>pf', function() require('telescope.builtin').find_files() end, desc = "Find files" },
        -- git files inside a repo, all files outside one
        { '<C-p>', function()
            local builtin = require('telescope.builtin')
            if not pcall(builtin.git_files) then builtin.find_files() end
        end, desc = "Git files" },
        { '<leader>ps', function()
            require('telescope.builtin').grep_string({ search = vim.fn.input("Grep > ") })
        end, desc = "Grep" },
        { '<leader>vh', function() require('telescope.builtin').help_tags() end, desc = "Help tags" },
    },
    config = function()
        local telescope = require("telescope")
        local telescopeConfig = require("telescope.config")


        local vimgrepArguments = { unpack(telescopeConfig.values.vimgrep_arguments) }
        table.insert(vimgrepArguments, "--hidden")
        table.insert(vimgrepArguments, "--glob")
        table.insert(vimgrepArguments, "!**/.git/*")

        local previewers = require("telescope.previewers")

        telescope.setup({
            defaults = {
                vimgrep_arguments = vimgrepArguments,
                -- render images in the preview with snacks.image, text as usual
                buffer_previewer_maker = function(filepath, bufnr, opts)
                    local ok, snacks = pcall(require, "snacks")
                    if ok and snacks.image and snacks.image.supports_file(filepath) then
                        snacks.image.buf.attach(bufnr, { src = filepath })
                        return
                    end
                    previewers.buffer_previewer_maker(filepath, bufnr, opts)
                end,
            },
            pickers = {
                find_files = {
                    find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
                },
            },
        })
        -- fzf-native was installed but never loaded; this makes sorting much faster
        telescope.load_extension('fzf')
    end
}
