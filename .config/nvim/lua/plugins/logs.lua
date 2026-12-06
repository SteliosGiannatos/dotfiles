-- .log detection lives in the plugin's ftdetect/, which lazy.nvim reads at startup,
-- so loading on the filetype is enough
return {
    'fei6409/log-highlight.nvim',
    ft = "log",
    opts = {},
}
