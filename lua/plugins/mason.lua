-- ============================================================
--  plugins/mason.lua
--  Mason — zarządza instalacją LSP serverów
-- ============================================================

vim.pack.add({
	{ src = "https://github.com/williamboman/mason.nvim" },
	{ src = "https://github.com/williamboman/mason-lspconfig.nvim" },
})

local ok_mason, mason = pcall(require, "mason")
if not ok_mason then
	return
end

mason.setup({
	ui = {
		border = "rounded",
		icons = {
			package_installed = "✓",
			package_pending = "➜",
			package_uninstalled = "✗",
		},
	},
})

local ok_mlsp, mason_lspconfig = pcall(require, "mason-lspconfig")
if not ok_mlsp then
	return
end

mason_lspconfig.setup({
	ensure_installed = {
		"lua_ls",
		"basedpyright",
	},
	automatic_installation = true,
})
