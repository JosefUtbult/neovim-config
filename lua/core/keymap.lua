vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set the timeout length between chained key presses
vim.o.timeoutlen = 800

-- Map jj to escape
vim.keymap.set('i', 'jj', '<Esc>', {silent = true})

-- Clear the search on <leader>h
vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>', {silent = true})

-- Go to the end of the line with qq
vim.keymap.set('i', 'qq', '<C-O><End>', {silent = true})

-- Reverse lines in visual mode
vim.keymap.set('v', 't', ':!tac<CR>', {silent = true})

-- Copy to global buffer
vim.keymap.set({'n', 'v'}, 'Y', '"+y')
vim.keymap.set('n', 'YY', '"+yy')

-- Enter normal mode from terminal mode
vim.keymap.set('t', '<C-n>', '<C-\\><C-n>', { noremap = true, silent = true })

-- terminal-mode window navigation with Ctrl-hjkl
vim.keymap.set('t', '<C-h>', [[<C-\><C-n><C-w>h]], { noremap = true, silent = true })
vim.keymap.set('t', '<C-j>', [[<C-\><C-n><C-w>j]], { noremap = true, silent = true })
vim.keymap.set('t', '<C-k>', [[<C-\><C-n><C-w>k]], { noremap = true, silent = true })
vim.keymap.set('t', '<C-l>', [[<C-\><C-n><C-w>l]], { noremap = true, silent = true })

-- Open a new buffer with the same file as the last
function clone_tab()
	local current_file = vim.api.nvim_buf_get_name(0)
	if current_file ~= "" then
		vim.cmd("tabnew " .. current_file)
	else
		print("No file in the current buffer!")
	end
end

-- Tab behaviour
vim.keymap.set('n', '<leader><leader>', ':tabnext<CR>',					{silent = true})
vim.keymap.set('n', '<leader>n',				':tabnew<CR>',					{silent = true})
vim.keymap.set('n', '<leader>m',				':lua clone_tab()<CR>', {silent = true})
vim.keymap.set('n', '<leader>c',				':tabclose<CR>',				{silent = true})
vim.keymap.set('n', '<leader>1',				'1gt',									{silent = true})
vim.keymap.set('n', '<leader>2',				'2gt',									{silent = true})
vim.keymap.set('n', '<leader>3',				'3gt',									{silent = true})
vim.keymap.set('n', '<leader>4',				'4gt',									{silent = true})
vim.keymap.set('n', '<leader>5',				'5gt',									{silent = true})
vim.keymap.set('n', '<leader>6',				'6gt',									{silent = true})
vim.keymap.set('n', '<leader>7',				'7gt',									{silent = true})
vim.keymap.set('n', '<leader>8',				'8gt',									{silent = true})
vim.keymap.set('n', '<leader>9',				'9gt',									{silent = true})
vim.keymap.set('n', '<leader>0',				'10gt',									{silent = true})

-- Move to brackets on double press
vim.keymap.set({'n', 'v'}, '{{', '[{')
vim.keymap.set({'n', 'v'}, '}}', ']}')
vim.keymap.set({'n', 'v'}, '((', '[(')
vim.keymap.set({'n', 'v'}, '))', '])')

-- Copy filename:linenumber
vim.keymap.set("n", "yl", function()
	local file = vim.fn.expand("%:t")
	local line = vim.fn.line(".")
	local text = file .. ":" .. line

	vim.fn.setreg('+', text)
	print("Yanked: " .. text)
end, { noremap = true, silent = true })

-- Go to next diagnostic
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })

-- Go to previous diagnostic
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Prev diagnostic" })
