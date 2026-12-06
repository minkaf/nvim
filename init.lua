----------------------
--- OPTIONS AND GLOBAL
----------------------

vim.g.mapleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4

vim.o.complete = ".,o"
vim.opt.autocomplete = true
vim.opt.completeopt = { "fuzzy", "menuone", "noselect", "popup" }
vim.o.pumheight = 7

vim.o.winborder = "rounded"
vim.o.pumborder = "rounded"

vim.opt.foldlevel = 99      -- Keep folds open by default when opening a file
vim.opt.foldlevelstart = 99 -- Ensure new buffers start with all folds open
vim.opt.foldenable = true   -- Enable folding globally

local function gh(repo)
	return "https://github.com/" .. repo
end

----------------------
--- KEYMPAS (LET'S LEAVE THIS TYPO HERE)
----------------------

local map = vim.keymap.set

map("n", "<leader>pv", vim.cmd.Ex)
map("n", "<M-->", "<C-w><C-->")
map("n", "<M-=>", "<C-w><C-+>")
map("n", "<M-,>", "<C-w><C-<>")
map("n", "<M-.>", "<C-w><C->>")

map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up" })

map("n", "<M-j>", vim.cmd.cnext)
map("n", "<M-k>", vim.cmd.cprev)

----------------------
--- AUTOCMD
----------------------

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:h 'clipboard'`
vim.api.nvim_create_autocmd("UIEnter", {
	callback = function()
		vim.o.clipboard = "unnamedplus"
	end,
})

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	callback = function()
		vim.hl.on_yank()
	end,
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if client and client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
		end

		if client and client:supports_method("textDocument/definition") then
			vim.keymap.set("n", "grd", vim.lsp.buf.definition)
		end
	end,
})

----------------------
--- PACKAGE
----------------------

vim.pack.add({
	-- Quickstart configs for LSP
	gh("neovim/nvim-lspconfig"),
	gh("mason-org/mason.nvim"),
	gh("mason-org/mason-lspconfig.nvim"),
	gh("folke/lazydev.nvim"),
	gh("j-hui/fidget.nvim"),

	-- Telescope
	gh("nvim-lua/plenary.nvim"),
	gh("nvim-telescope/telescope-fzf-native.nvim"),
	gh("nvim-telescope/telescope.nvim"),

	-- Colorscheme
	gh("edeneast/nightfox.nvim"),

	-- Formatting
	gh("stevearc/conform.nvim"),

	-- Git integration
	gh("tpope/vim-fugitive"),

	-- Treesitter
	gh("nvim-treesitter/nvim-treesitter"),
})

vim.cmd.colorscheme("nordfox")

vim.keymap.set("n", "<leader>gs", vim.cmd.Git)
