require("rose-pine").setup({
	styles = { italic = false },
})

function ColorMyPencils(opts)
	local t = opts.t
	local color = opts.color or "rose-pine"
	vim.cmd.colorscheme(color)

	if t then
		-- update = true keeps the theme's foreground; without it the whole group is replaced
		for _, group in ipairs({ "Normal", "NormalFloat", "SignColumn" }) do
			vim.api.nvim_set_hl(0, group, { bg = "none", update = true })
		end
	end
end

local opts = {
    color = "rose-pine-moon",
    t = true
}

ColorMyPencils(opts)
