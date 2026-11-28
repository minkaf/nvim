vim.pack.add({
	"https://github.com/folke/tokyonight.nvim",
	"https://github.com/edeneast/nightfox.nvim",
	"https://github.com/sainnhe/everforest",
	"https://github.com/rebelot/kanagawa.nvim",
	{ src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
	"https://github.com/ellisonleao/gruvbox.nvim",
	"https://github.com/sainnhe/gruvbox-material",
	"https://github.com/sainnhe/sonokai",
	"https://github.com/sainnhe/edge",
	"https://github.com/navarasu/onedark.nvim",
	"https://github.com/Mofiqul/dracula.nvim",
	"https://github.com/gbprod/nord.nvim",
	"https://github.com/projekt0n/github-nvim-theme",
	"https://github.com/Mofiqul/vscode.nvim",
	"https://github.com/Shatur/neovim-ayu",
	"https://github.com/nyoom-engineering/oxocarbon.nvim",
	"https://github.com/scottmckendry/cyberdream.nvim",
	"https://github.com/marko-cerovac/material.nvim",
	{ src = "https://github.com/bluz71/vim-nightfly-colors", name = "nightfly" },
	{ src = "https://github.com/bluz71/vim-moonfly-colors", name = "moonfly" },
	"https://github.com/savq/melange-nvim",
	"https://github.com/loctvl842/monokai-pro.nvim",
	"https://github.com/craftzdog/solarized-osaka.nvim",
})

require("nightfox").setup({
	options = {
		transparent = false,
	},
})

vim.g.everforest_background = 'hard'
vim.g.everforest_transparent_background = 0

vim.g.gruvbox_material_background = 'hard'

local default_scheme = "catppuccin"
local scheme_file = vim.fn.stdpath("state") .. "/colorscheme"

-- Load saved scheme (fallback to default if missing or invalid)
local ok_read, lines = pcall(vim.fn.readfile, scheme_file)
local saved = ok_read and lines[1] or nil
if not (saved and pcall(vim.cmd.colorscheme, saved)) then
	vim.cmd.colorscheme(default_scheme)
end

-- Persist any colorscheme change (e.g. from Telescope <leader>fc)
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("persist-colorscheme", { clear = true }),
	callback = function(args)
		vim.fn.writefile({ args.match }, scheme_file)
	end,
})
