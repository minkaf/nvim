vim.pack.add({
	"https://github.com/ibhagwan/fzf-lua",
})

local fzf = require("fzf-lua")
fzf.setup({
	files = { hidden = true },
	grep = { hidden = true },
})
-- Use fzf-lua for vim.ui.select (code actions, etc.)
fzf.register_ui_select()

vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "Find files" })
vim.keymap.set("n", "<leader>flg", fzf.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>fh", fzf.helptags, { desc = "Help tags" })
vim.keymap.set("n", "<leader>fk", fzf.keymaps, { desc = "Keymaps" })
vim.keymap.set("n", "<leader>fn", function()
	fzf.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find nvim config files" })

vim.keymap.set("n", "<leader>fd", fzf.diagnostics_document, { desc = "Diagnostics" })
-- Only list colorschemes from installed theme plugins: skip the ones bundled
-- with Neovim and the extras that mini.nvim ships
vim.keymap.set("n", "<leader>fc", function()
	local colors, seen = {}, {}
	for _, path in ipairs(vim.api.nvim_get_runtime_file("colors/*.{vim,lua}", true)) do
		local name = vim.fn.fnamemodify(path, ":t:r")
		local skip = vim.startswith(path, vim.env.VIMRUNTIME) or path:find("/mini.nvim/", 1, true)
		if not skip and not seen[name] then
			seen[name] = true
			table.insert(colors, name)
		end
	end
	table.sort(colors)
	fzf.colorschemes({ colors = colors })
end, { desc = "Colorscheme" })
vim.keymap.set("n", "<leader>go", fzf.lsp_live_workspace_symbols, { desc = "Workspace symbols" })
vim.keymap.set("n", "<leader>gO", fzf.lsp_document_symbols, { desc = "Document symbols" })
vim.keymap.set("n", "<leader>fgb", fzf.git_branches, { desc = "Git branches" } )

vim.keymap.set("n", "grd", fzf.lsp_definitions, { desc = "LSP Go to definitions" })
