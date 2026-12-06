return {
    "nvim-treesitter/nvim-treesitter-context",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
        enable = true,
        max_lines = 0,            -- no limit on the context window height
        min_window_height = 0,
        line_numbers = true,
        multiline_threshold = 20, -- max lines shown for a single context
        trim_scope = 'outer',
        mode = 'cursor',
        zindex = 20,
    },
}
