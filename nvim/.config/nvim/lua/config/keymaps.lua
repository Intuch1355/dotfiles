-- KEYMAPS
-- General editor keybindings

local map = vim.keymap.set

-- File explorer
map("n", "<leader>cd", vim.cmd.Ex, {
	desc = "Open file explorer",
})

-- Clear search highlighting
map("n", "<leader>nh", "<cmd>nohlsearch<CR>", {
	desc = "Clear search highlighting",
})

-- Keep cursor centered when scrolling
map("n", "<C-d>", "<C-d>zz", {
	desc = "Scroll down",
})

map("n", "<C-u>", "<C-u>zz", {
	desc = "Scroll up",
})

-- Keep search results centered
map("n", "n", "nzzzv", {
	desc = "Next search result",
})

map("n", "N", "Nzzzv", {
	desc = "Previous search result",
})

-- Exit insert mode
map("i", "<C-c>", "<Esc>", {
	desc = "Exit insert mode",
})

-- Indent selected lines with Tab
map("v", "<Tab>", ">gv", {
	desc = "Indent selected lines",
})

-- Unindent selected lines with Shift-Tab
map("v", "<S-Tab>", "<gv", {
	desc = "Unindent selected lines",
})
