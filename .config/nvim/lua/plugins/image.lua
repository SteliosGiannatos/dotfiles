-- Real image rendering (kitty graphics protocol: Ghostty, also through tmux with
-- allow-passthrough). Opening an image file shows it, and Telescope uses it for previews.
return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        image = { enabled = true },
    },
}
