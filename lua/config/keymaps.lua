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

vim.keymap.set("n", "<leader>cp", function()
	local curr_buffer_path = vim.api.nvim_buf_get_name(0)
	vim.fn.setreg("+", curr_buffer_path, "c")
	print(curr_buffer_path .. " copied to clipboard!")
end)

-- Open a 15-line horizontal terminal at the bottom with <leader>t
vim.keymap.set("n", "<leader>tt", function()
	vim.ui.input({
		prompt = "Terminal> ",
		completion = "shellcmdline",
	}, function(input)
		if input == nil then
			return
		end

		vim.cmd("botright 15split | terminal " .. input)
		vim.cmd.startinsert()
	end)
end)
