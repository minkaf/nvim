----------------------
--- OPTIONS AND GLOBAL
----------------------

vim.g.mapleader = " "

vim.o.guicursor = ""
vim.opt.wrap = false
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.o.swapfile = false
vim.o.backup = false
vim.o.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.o.undofile = true

vim.o.hlsearch = false
vim.o.incsearch = true
vim.o.smartcase = true
vim.o.ignorecase = true

vim.o.termguicolors = true

vim.o.scrolloff = 8
vim.o.signcolumn = "yes"

vim.o.updatetime = 80

vim.o.colorcolumn = "100"

vim.o.complete = ".,o"
vim.opt.autocomplete = true
vim.opt.completeopt = { "fuzzy", "menuone", "noselect", "popup" }
vim.o.pumheight = 7

vim.o.winborder = "rounded"
vim.o.pumborder = "rounded"

vim.opt.foldlevel = 99 -- Keep folds open by default when opening a file
vim.opt.foldlevelstart = 99 -- Ensure new buffers start with all folds open
vim.opt.foldenable = true -- Enable folding globally

-- -- Turn inline virtual text diagnostics back ON
-- vim.diagnostic.config({
-- 	virtual_text = true,
-- })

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

map("i", "<C-c>", "<Esc>")
map("n", "<C-c>", vim.cmd.nohl)

map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "J", "mzJ`z")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")
map("n", "<C-o>", "<C-o>zzzv")

map("x", "<leader>p", '"_dP')
map("n", "<leader>Y", [["+Y]])

map({ "n", "v" }, "<leader>y", [["+y]])
map("n", "<leader>Y", [["+Y]])

map("n", "<M-n>", vim.cmd.tabnew)
map("n", "<C-n>", vim.cmd.tabnext)
map("n", "<C-p>", vim.cmd.tabprevious)

map("n", "<leader>rs", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
map("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- Copy relative file path (e.g., lua/plugins/init.lua)
vim.keymap.set("n", "<leader>cp", function()
	local path = vim.fn.expand("%")
	vim.fn.setreg("+", path)
	vim.notify("Copied relative path: " .. path)
end, { desc = "Copy relative file path" })

-- Copy full/absolute file path (e.g., /Users/name/project/lua/plugins/init.lua)
vim.keymap.set("n", "<leader>cP", function()
	local path = vim.fn.expand("%:p")
	vim.fn.setreg("+", path)
	vim.notify("Copied full path: " .. path)
end, { desc = "Copy absolute file path" })

----------------------
--- AUTOCMD
----------------------

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.on_yank()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	callback = function()
        vim.hl.hl_op()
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

	-- Colorscheme & Appearance
	gh("edeneast/nightfox.nvim"),
    gh("rose-pine/neovim"),
    gh("vague-theme/vague.nvim"),
    gh("folke/tokyonight.nvim"),

	-- Formatting
	gh("stevearc/conform.nvim"),

	-- Git integration
	gh("tpope/vim-fugitive"),

	-- Treesitter
	gh("nvim-treesitter/nvim-treesitter"),
    gh("nvim-treesitter/nvim-treesitter-context"),

    gh("lukas-reineke/indent-blankline.nvim"),

	-- Harpoon
	gh("nvim-lua/plenary.nvim"),
	{
		src = gh("ThePrimeagen/harpoon"),
		version = "harpoon2",
	},

	-- Oil
	gh("stevearc/oil.nvim"),
})

vim.keymap.set("n", "<leader>gs", vim.cmd.Git)

-- PACKADD
vim.cmd("packadd nvim.undotree")
vim.cmd('packadd cfilter')

vim.keymap.set("n", "<leader>u", "<cmd>Undotree<cr>", { desc = "Toggle Undotree" })
