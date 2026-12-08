function ColorMyPencils(color, t)
	t = t and true
	color = color or "nordfox"
	vim.cmd.colorscheme(color)

	if t then
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
	end
end

ColorMyPencils("nordfox", false)
