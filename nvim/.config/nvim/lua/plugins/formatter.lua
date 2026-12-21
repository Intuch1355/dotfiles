-- FORMATTER
-- Automatic formatting with conform.nvim

return {
	{
		"stevearc/conform.nvim",

		event = { "BufWritePre" },
		cmd = { "ConformInfo" },

		keys = {
			{
				"<F3>",
				function()
					require("conform").format({
						async = true,
						lsp_format = "fallback",
					})
				end,
				mode = { "n", "v" },
				desc = "Format code",
			},
		},

		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "isort", "black" },
				rust = { "rustfmt" },
				c = { "clang-format" },
				cpp = { "clang-format" },
				go = { "goimports" },
				html = { "prettier" },
				css = { "prettier" },
				javascript = { "prettier" },
				javascriptreact = { "prettier" },
				typescript = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				sh = { "shfmt" },
				bash = { "shfmt" },
			},

			format_on_save = {
				timeout_ms = 2500,
				lsp_format = "fallback",
			},
		},
	},
}
