local fzf = require("fzf-lua")

fzf.setup({
	keymap = {
		fzf = {
			true,
			["ctrl-q"] = "select-all+accept", -- select all & send to quickfix
		},
	},
})

vim.keymap.set("n", "<leader>ff", function()
	fzf.files({ hidden = false })
end, { desc = "Find files" })

vim.keymap.set("n", "<leader>fa", function()
	fzf.files({
		hidden = true,
		no_ignore = true,
		fd_opts = "--color=never --type f --type l", -- the default opts exclude .git
	})
end, { desc = "Find files (hidden + ignored + .git)" })

-- live_grep treats the prompt as a ripgrep regex (<C-g> switches to fuzzy filtering the results);
-- grep_project fuzzy matches over all lines
vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fz", fzf.grep_project, { desc = "Fuzzy grep" })
vim.keymap.set("n", "<leader>fh", fzf.helptags, { desc = "Help tags" })
vim.keymap.set("n", "<leader>fk", fzf.keymaps, { desc = "Keymaps" })

vim.keymap.set("n", "<leader>fn", function()
	fzf.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find Neovim config files" })

vim.keymap.set("n", "<leader>fb", fzf.git_branches, { desc = "Git branches" })
vim.keymap.set("n", "<leader>fss", fzf.lsp_live_workspace_symbols, { desc = "Workspace symbols" })
vim.keymap.set("n", "<leader>fsd", fzf.lsp_document_symbols, { desc = "Document symbols" })
vim.keymap.set("n", "<leader>fd", fzf.diagnostics_workspace, { desc = "Diagnostics" })
