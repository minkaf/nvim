vim.g.mapleader = " "

vim.keymap.set("n", "<leader>pv", vim.cmd.Oil)
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y')
vim.keymap.set("n", "<leader>Y", '"+yy')

vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<C-c>", vim.cmd.nohl)

vim.keymap.set("n", "<M-j>", vim.cmd.cnext)
vim.keymap.set("n", "<M-k>", vim.cmd.cprev)

vim.keymap.set("n", "<M-->", "<C-w><C-->")
vim.keymap.set("n", "<M-=>", "<C-w><C-+>")
vim.keymap.set("n", "<M-,>", "<C-w><C-<>")
vim.keymap.set("n", "<M-.>", "<C-w><C->>")

