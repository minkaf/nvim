vim.pack.add({
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
})

require("blink.cmp").setup({
	keymap = { preset = "default" },
	completion = {
		documentation = { auto_show = true },
	},
	signature = { enabled = true },
})
