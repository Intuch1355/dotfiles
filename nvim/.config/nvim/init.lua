-- Set leader keys before loading plugins
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load general editor options
require("config.options")

-- Load general keybindings
require("config.keymaps")

-- Load the plugin manager and plugins
require("config.lazy")
