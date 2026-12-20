-- FORMATTER
-- Automatic formatting with conform.nvim

return {
	{
		"stevearc/conform.nvim",

		dependencies = {
			"mason-org/mason.nvim",
		},

		event = { "BufWritePre" },
		cmd = { "ConformInfo" },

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

		config = function(_, opts)
			require("conform").setup(opts)

			vim.keymap.set("n", "<F3>", function()
				require("conform").format({
					async = true,
					lsp_format = "fallback",
				})
			end, {
				desc = "Format code",
			})
		end,
	},

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",

		dependencies = {
			"mason-org/mason.nvim",
		},

		opts = {
			ensure_installed = {
				"stylua",
				"isort",
				"black",
				"clang-format",
				"goimports",
				"prettier",
				"shfmt",
			},

			auto_update = false,
			run_on_start = true,
		},
	},
}
