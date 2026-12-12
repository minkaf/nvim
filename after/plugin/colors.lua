function ColorMyPencils(opts)
	local t = opts.t
	local color = opts.color or "rose-pine"
	vim.cmd.colorscheme(color)

	if t then
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
	end
end

ColorMyPencils({ color = "nightfox", t = true })
