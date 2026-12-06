return {
    "crispgm/nvim-go",
    dependencies = { "nvim-lua/plenary.nvim" },
    ft = { "go", "gomod" },
    config = function()
        require('go').setup({
            tags_name = 'json',
            tags_options = {}
        })

        -- Runs a tag command on the visual selection, or on the struct under the cursor in normal mode
        local function tag_cmd(cmd)
            return function()
                local mode = vim.fn.mode()
                if mode == 'v' or mode == 'V' or mode == '\22' then
                    -- leave visual mode first so the '< and '> marks point at the current selection
                    vim.cmd("normal! \27")
                    vim.cmd("'<,'>" .. cmd)
                else
                    vim.cmd(cmd)
                end
            end
        end

        vim.keymap.set({ 'n', 'v' }, '<leader>gtt', tag_cmd("GoAddTags json,xml,yaml,csv"), { silent = true })
        vim.keymap.set({ 'n', 'v' }, '<leader>gtc', tag_cmd("GoClearTags"), { silent = true })
    end
}
