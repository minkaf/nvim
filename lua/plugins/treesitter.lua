-- nvim-treesitter (main branch rewrite). Requires: tree-sitter-cli >= 0.26.1, curl, tar, a C compiler.
-- Parsers must match the plugin version, so update them whenever the plugin changes.
-- Registered before vim.pack.add() so it also fires on first install.
vim.api.nvim_create_autocmd("PackChanged", {
	group = vim.api.nvim_create_augroup("treesitter-update", { clear = true }),
	callback = function(ev)
		local name, kind = ev.data.spec.name, ev.data.kind
		if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
			if not ev.data.active then
				vim.cmd.packadd("nvim-treesitter")
			end
			vim.cmd("TSUpdate")
		end
	end,
})

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	"https://github.com/nvim-treesitter/nvim-treesitter-context",
})

local parsers = {
	"bash",
	"c",
	"css",
	"diff",
	"go",
	"gomod",
	"gosum",
	"html",
	"javascript",
	"json",
	"lua",
	"luadoc",
	"markdown",
	"markdown_inline",
	"query",
	"regex",
	"tsx",
	"typescript",
	"vim",
	"vimdoc",
	"yaml",
}

if vim.fn.executable("tree-sitter") == 1 then
	-- Async, and a no-op for parsers that are already installed.
	require("nvim-treesitter").install(parsers)
else
	vim.notify("nvim-treesitter: tree-sitter-cli not found, parsers won't be installed", vim.log.levels.WARN)
end

-- Sticky header showing the function/class/block the cursor is inside.
require("treesitter-context").setup({
	max_lines = 5, -- never let the context window eat more than 5 lines
	min_window_height = 20, -- hide it in small splits
	multiline_threshold = 1, -- show only the first line of a multi-line signature
})

-- Jump up to the context line (count = how many levels: 2[c goes two scopes up).
-- In diff mode, keep Vim's built-in [c (previous change) instead.
vim.keymap.set("n", "[c", function()
	if vim.wo.diff then
		vim.cmd("normal! " .. vim.v.count1 .. "[c")
	else
		require("treesitter-context").go_to_context(vim.v.count1)
	end
end, { silent = true, desc = "Jump to treesitter context" })
vim.keymap.set("n", "<leader>tc", "<cmd>TSContext toggle<CR>", { desc = "Toggle treesitter context" })

-- Highlighting, folds and indentation are not enabled automatically; turn them on
-- for every buffer whose filetype has a parser available.
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
	callback = function(ev)
		local lang = vim.treesitter.language.get_lang(ev.match)
		if not lang or not vim.treesitter.language.add(lang) then
			return
		end

		vim.treesitter.start(ev.buf, lang)

		vim.wo[0][0].foldmethod = "expr"
		vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
		vim.wo[0][0].foldlevel = 99 -- start with everything unfolded

		-- Experimental upstream; only use it where an indents query exists.
		if vim.treesitter.query.get(lang, "indents") then
			vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end,
})
