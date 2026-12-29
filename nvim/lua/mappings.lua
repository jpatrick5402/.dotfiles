-- Save all and quit
vim.keymap.set("n", "<F2>", "<cmd>wa<CR><cmd>qa<CR>", { desc = "Save all and quit" })

-- Save current file
vim.keymap.set("n", "<leader>q", "<cmd>qa<CR>", { desc = "[Q]uit all" })
vim.keymap.set("n", "<leader>w", "<cmd>write<CR>", { desc = "[W]rite file" })

-- Close current buffer without closing the window layout
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "[B]uffer [D]elete" })

-- Cycle buffers
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })

-- Keep cursor centered when jumping / searching
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down, centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up, centered" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result, centered" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result, centered" })

-- Move selected lines up/down in visual mode
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Switch between toggleterm terminals
for i = 1, 4 do
	vim.keymap.set("n", "<C-" .. i .. ">", "<cmd>ToggleTerm " .. i .. "<CR>", {
		desc = "Toggle terminal " .. i,
		silent = true,
	})
end

-- Ctrl+Backspace deletes the whole word (insert mode)
vim.keymap.set("i", "<C-BS>", "<C-w>", { desc = "Delete word before cursor" })
