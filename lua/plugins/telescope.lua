vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
})

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "Telescope keymaps" })
vim.keymap.set("n", "<leader>fn", function()
	builtin.find_files({
		cwd = vim.fn.stdpath("config"),
	})
end, { desc = "Telescope keymaps" })

vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "Telescope diagnostic" })
vim.keymap.set("n", "<leader>fc", builtin.colorscheme, { desc = "Telescope colorscheme" })
vim.keymap.set("n", "<leader>go", builtin.lsp_dynamic_workspace_symbols, { desc = "Telescope workspace symbols" })
vim.keymap.set("n", "<leader>gO", builtin.lsp_document_symbols, { desc = "Telescope document symbols" })
