require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		-- Conform will run the first available formatter
		javascript = { "prettier" },
		typescript = { "prettier" },
	},
})

vim.keymap.set('n', '<leader>cf', require("conform").format)
