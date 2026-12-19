require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
        python = { "black" },
        nix = { "nixpkgs_fmt" },
		-- Conform will run the first available formatter
		javascript = { "prettier" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		javascriptreact = { "prettier" },
		markdown   = { "prettier" },
	},
})

vim.keymap.set("n", "<leader>cf", require("conform").format)
