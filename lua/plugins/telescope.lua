-- ============================================================
--  plugins/telescope.lua
-- ============================================================

vim.pack.add({
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },
})

local ok, telescope = pcall(require, "telescope")
if not ok then
	return
end

telescope.setup({
	defaults = {
		prompt_prefix = "  ",
		selection_caret = " ",
		layout_strategy = "horizontal",
		layout_config = {
			horizontal = { preview_width = 0.55 },
		},
		file_ignore_patterns = { "node_modules", ".git/", "__pycache__" },
	},
})
