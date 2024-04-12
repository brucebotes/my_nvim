vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.cmd("set ignorecase")
vim.cmd("set smartcase")

vim.g.maplocaleader = " "
vim.g.mapleader = " "

-- Navigate vim panes better
vim.keymap.set('n', '<c-k>', ':wincmd k<CR>')
vim.keymap.set('n', '<c-j>', ':wincmd j<CR>')
vim.keymap.set('n', '<c-h>', ':wincmd h<CR>')
vim.keymap.set('n', '<c-l>', ':wincmd l<CR>')

vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>')
vim.wo.number = true

-- set filetypes for jet using vim autocmd style via lua
-- it will run when a buffer is opened and read
--  see https://neovim.discourse.group/t/autocmd-to-lua-for-filetype/3840
-- see https://neovim.discourse.group/t/introducing-filetype-lua-and-a-call-for-help/1806

vim.api.nvim_create_autocmd(
    {
        "BufNewFile",
        "BufRead",
    },
    {
        pattern = "*.jet",
        callback = function()
            if vim.fn.search("{{.\\+}}", "nw") ~= 0 then
                local buf = vim.api.nvim_get_current_buf()
                vim.api.nvim_buf_set_option(buf, "filetype", "html")
                vim.api.nvim_buf_set_option(buf, "syntax", "javascript")
            end
        end
    }
)
