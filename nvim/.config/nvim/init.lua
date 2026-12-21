-- Set leader keys before loading plugins
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- macOS development tools
if vim.fn.has("mac") == 1 then
	vim.env.PATH = table.concat({
		"/opt/homebrew/opt/llvm/bin",
		vim.fn.expand("$HOME/go/bin"),
		vim.env.PATH,
	}, ":")
end

-- Load general editor options
require("config.options")

-- Load general keybindings
require("config.keymaps")

-- Load the plugin manager and plugins
require("config.lazy")
