vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})

vim.wo.foldmethod = "expr"
vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"

-- Auto-install missing parsers and start treesitter on FileType
vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function(args)
		local lang = vim.treesitter.language.get_lang(args.match) or args.match
		local ts = require("nvim-treesitter")

		-- Check if nvim-treesitter supports this language and it isn't installed yet
		local installed = vim.tbl_contains(ts.get_installed(), lang)
		local available = vim.tbl_contains(ts.get_available(), lang)

		if available and not installed then
			ts.install(lang):await(function()
				pcall(vim.treesitter.start, args.buf, lang)
			end)
		else
			pcall(vim.treesitter.start, args.buf, lang)
		end
	end,
})

require("treesitter-context").setup({
	-- How many lines the window should span. Values <= 0 mean no limit.
	-- Can be '<int>%' like '30%' - to specify percentage of win.height
	max_lines = 5,
	trim_scope = "outer",
})

-- Toggle treesitter-context with <leader>uc
vim.keymap.set("n", "<leader>uc", function()
	require("treesitter-context").toggle()
end, { desc = "Toggle Treesitter Context" })

-- local highlight = {
--     "White",
-- }
--
-- local hooks = require("ibl.hooks")
--
-- -- create the highlight groups in the highlight setup hook, so they are reset
-- -- every time the colorscheme changes
-- hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
--     vim.api.nvim_set_hl(0, "White", { fg = "#61AFEF" })
-- end)
--
require("ibl").setup({
	scope = {
		enabled = false,
	},
})
