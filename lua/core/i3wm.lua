-- Integrate neovim into I3. Follow [this guide](https://github.com/tom-anders/easy-i3-neovim-nav)

vim.fn.serverstart(vim.fn.tempname())
vim.o.titlestring = "nvim %F -- [" .. vim.v.servername .. "]"
vim.o.title = true
