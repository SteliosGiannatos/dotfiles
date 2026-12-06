-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out,                            "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

require("remap")
require("set")

require("lazy").setup("plugins", {
    -- every plugin spec says when it loads (keys/cmd/ft/event); plugins without one load at startup
    install = { colorscheme = { "catppuccin" } },
    change_detection = { notify = false },
    -- no plugin here needs luarocks; this silences the checkhealth error
    rocks = { enabled = false },
    performance = {
        rtp = {
            -- built-in plugins that are never used here
            disabled_plugins = {
                "gzip",         -- editing .gz files
                "tarPlugin",    -- browsing .tar files
                "zipPlugin",    -- browsing .zip files
                "netrwPlugin",  -- file explorer: oil replaces it
                "tohtml",       -- :TOhtml
                "tutor",        -- :Tutor
                "rplugin",      -- legacy remote plugins (python/node hosts)
            },
        },
    },
})
