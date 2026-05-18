-- ============================================================
--  plugins/treesitter.lua
-- ============================================================

vim.pack.add({
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
})

local ok, treesitter = pcall(require, "nvim-treesitter.configs")
if not ok then
	return
end

treesitter.setup({
	ensure_installed = { "lua", "python", "vim", "vimdoc", "markdown" },
	auto_install = true,
	highlight = {
		enable = true,
	},
	indent = {
		enable = true,
	},
})
