return {
    'jiangmiao/auto-pairs',
    event = "InsertEnter",
    config = function()
        -- the plugin sets itself up on BufEnter, which already fired for the current buffer
        vim.fn.AutoPairsTryInit()
    end,
}
