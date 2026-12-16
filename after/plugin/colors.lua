function ColorMyPencils(opts)
	local t = opts.t
	local color = opts.color or "rose-pine"
	vim.cmd.colorscheme(color)

	if t then
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
	end
end

local opts = {
    color = "tokyonight",
    t = true
}

ColorMyPencils(opts)

vim.keymap.set("n", "<leader>tp", function()
    opts.t = !opts.t
    ColorMyPencils(opts)
end, { desc = "Toggle transparent" })
