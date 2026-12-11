require("mason").setup()
require("mason-lspconfig").setup()
require("fidget").setup()

vim.api.nvim_create_autocmd("FileType", {
	pattern = "lua",
	once = true,
	callback = function()
		require("lazydev").setup({
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		})
	end,
})

-- basedpyright defaults to "recommended" mode, which is very strict.
-- Tone it down to something closer to plain pyright "basic".
vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "basic", -- "off" | "basic" | "standard" | "strict" | "recommended" | "all"
				diagnosticMode = "openFilesOnly",
				inlayHints = {
					variableTypes = false,
					callArgumentNames = false,
					functionReturnTypes = false,
				},
				diagnosticSeverityOverrides = {
					reportAny = false,
					reportExplicitAny = false,
					reportUnknownMemberType = false,
					reportUnknownVariableType = false,
					reportUnknownArgumentType = false,
					reportUnknownParameterType = false,
					reportMissingTypeStubs = false,
					reportMissingParameterType = false,
					reportUnusedCallResult = false,
					reportImplicitOverride = false,
					reportOptionalMemberAccess = "warning",
					reportAttributeAccessIssue = "warning",
				},
			},
		},
	},
})
