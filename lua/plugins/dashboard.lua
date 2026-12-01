vim.pack.add({
	"https://github.com/nvim-mini/mini.nvim",
})

local starter = require("mini.starter")

local function config_files()
	require("fzf-lua").files({ cwd = vim.fn.stdpath("config") })
end

starter.setup({
	header = "静  ·  a m i n  ·  静",
	items = {
		{ section = "Actions", name = "Find file", action = "FzfLua files" },
		{ section = "Actions", name = "Grep", action = "FzfLua live_grep" },
		{ section = "Actions", name = "Explore", action = "Oil" },
		{ section = "Actions", name = "Config", action = config_files },
		{ section = "Actions", name = "Quit", action = "qall" },
		starter.sections.recent_files(5, false, true),
	},
	content_hooks = {
		starter.gen_hook.adding_bullet("  "),
		starter.gen_hook.aligning("center", "center"),
	},
	footer = "",
	query_updaters = "abcdefghijklmnopqrstuvwxyz0123456789_-.",
	silent = true,
})
