vim.pack.add({
	{ src = "https://github.com/j-hui/fidget.nvim" },
	{ src = "https://github.com/tribela/transparent.nvim" },
})

require("fidget").setup({})
require("transparent").setup({
	auto = false
})
require("transparent").state.enabled = false

vim.cmd.packadd("nvim.undotree")
vim.keymap.set("n", "<leader>u", require("undotree").open)
vim.keymap.set("n", "<leader>tp", vim.cmd.TransparentToggle)
