-- LSP
-- Native Neovim LSP configuration

return {
	"neovim/nvim-lspconfig",

	config = function()
		-- Lua-specific settings
		vim.lsp.config("lua_ls", {
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim" },
					},
					workspace = {
						checkThirdParty = false,
					},
				},
			},
		})

		-- Enable language servers
		vim.lsp.enable({
			"pyright",
			"rust_analyzer",
			"lua_ls",
			"clangd",
			"html",
			"cssls",
			"ts_ls",
			"bashls",
			"gopls",
		})

		-- Inlay hints
		vim.lsp.inlay_hint.enable(true)

		-- Diagnostics
		vim.diagnostic.config({
			severity_sort = true,
			float = {
				border = "rounded",
				source = "if_many",
			},
		})

		-- LSP keymaps
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("UserLspConfig", {
				clear = true,
			}),

			callback = function(event)
				local map = vim.keymap.set
				local opts = { buffer = event.buf }

				map("n", "K", vim.lsp.buf.hover, opts)
				map("n", "gd", vim.lsp.buf.definition, opts)
				map("n", "gD", vim.lsp.buf.declaration, opts)
				map("n", "gi", vim.lsp.buf.implementation, opts)
				map("n", "go", vim.lsp.buf.type_definition, opts)
				map("n", "gr", vim.lsp.buf.references, opts)
				map("n", "gs", vim.lsp.buf.signature_help, opts)

				-- Diagnostics
				map("n", "gl", vim.diagnostic.open_float, opts)

				-- Rename
				map("n", "<F2>", vim.lsp.buf.rename, opts)

				-- Code actions
				map("n", "<F4>", vim.lsp.buf.code_action, opts)
			end,
		})
	end,
}
