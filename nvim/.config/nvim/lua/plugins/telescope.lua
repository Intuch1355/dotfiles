-- TELESCOPE
-- Fuzzy finder for files, text, and buffers

return {
	"nvim-telescope/telescope.nvim",
	branch = "master",

	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons",
	},

	config = function()
		local telescope = require("telescope")
		local builtin = require("telescope.builtin")

		telescope.setup({
			defaults = {
				file_ignore_patterns = {
					"%.git/",
					"node_modules/",
				},
			},
		})

		local map = vim.keymap.set

		-- Find files
		map("n", "<leader>ff", builtin.find_files, {
			desc = "Find files",
		})

		-- Find Git-tracked files
		map("n", "<leader>fg", builtin.git_files, {
			desc = "Find Git files",
		})

		-- Find recent files
		map("n", "<leader>fo", builtin.oldfiles, {
			desc = "Find recent files",
		})

		-- Find quickfix entries
		map("n", "<leader>fq", builtin.quickfix, {
			desc = "Find quickfix items",
		})

		-- Search Neovim help
		map("n", "<leader>fh", builtin.help_tags, {
			desc = "Search help",
		})

		-- Find open buffers
		map("n", "<leader>fb", builtin.buffers, {
			desc = "Find buffers",
		})

		-- Search word under cursor
		map("n", "<leader>fs", builtin.grep_string, {
			desc = "Search current word",
		})

		-- Search current filename without extension
		map("n", "<leader>fc", function()
			builtin.grep_string({
				search = vim.fn.expand("%:t:r"),
			})
		end, {
			desc = "Search current filename",
		})

		-- Find files in Neovim configuration
		map("n", "<leader>fi", function()
			builtin.find_files({
				cwd = vim.fn.stdpath("config"),
			})
		end, {
			desc = "Find Neovim config files",
		})

		-- Search all project text (additional mapping)
		map("n", "<leader>fG", builtin.live_grep, {
			desc = "Search project text",
		})
	end,
}
