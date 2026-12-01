vim.pack.add({
	"https://github.com/sainnhe/everforest", -- everforest
	"https://github.com/ellisonleao/gruvbox.nvim", -- gruvbox
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" }, -- rose-pine
	"https://github.com/folke/tokyonight.nvim", -- galaxy, halo, idol, rain, yoru
	"https://github.com/rebelot/kanagawa.nvim", -- rain, yoru
	"https://github.com/edeneast/nightfox.nvim", -- konbini (terafox), tomorrow-night (nightfox)
})

require("nightfox").setup({
	options = {
		transparent = false,
	},
})

vim.g.everforest_background = 'hard'
vim.g.everforest_transparent_background = 0

local default_scheme = "catppuccin"
local scheme_file = vim.fn.stdpath("state") .. "/colorscheme"

-- Load saved scheme (fallback to default if missing or invalid)
local ok_read, lines = pcall(vim.fn.readfile, scheme_file)
local saved = ok_read and lines[1] or nil
if not (saved and pcall(vim.cmd.colorscheme, saved)) then
	vim.cmd.colorscheme(default_scheme)
end

-- Persist any colorscheme change (e.g. from fzf-lua <leader>fc)
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("persist-colorscheme", { clear = true }),
	callback = function(args)
		vim.fn.writefile({ args.match }, scheme_file)
	end,
})
