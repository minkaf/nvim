local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })

vim.keymap.set("n", "<leader>fa", function()
    builtin.find_files({
        hidden = true,
        no_ignore = true,
    })
end, { desc = "Telescope find files" })

vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })

vim.keymap.set("n", "<leader>fc", builtin.colorscheme, { desc = "Telescope colorscheme" })
vim.keymap.set("n", "<leader>fn", function()
	builtin.find_files({
		cwd = vim.fn.stdpath("config"),
	})
end)

vim.keymap.set("n", "<leader>fb", builtin.git_branches, { desc = "Telescope git branches" })
vim.keymap.set("n", "<leader>fss", builtin.lsp_dynamic_workspace_symbols, { desc = "Workspace symbols" })
vim.keymap.set("n", "<leader>fsd", builtin.lsp_document_symbols, { desc = "Workspace symbols" })
vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Diagnostic" })
