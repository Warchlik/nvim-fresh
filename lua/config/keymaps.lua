-- ============================================================
--  config/keymaps.lua
-- ============================================================
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- ── Ogólne ──────────────────────────────────────────────────
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Zapisz plik" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Zamknij okno" })
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Wyczyść highlight" })

-- ── Nawigacja między splitami ────────────────────────────────
map("n", "<C-h>", "<C-w>h", { desc = "Split lewo" })
map("n", "<C-l>", "<C-w>l", { desc = "Split prawo" })
map("n", "<C-j>", "<C-w>j", { desc = "Split dół" })
map("n", "<C-k>", "<C-w>k", { desc = "Split góra" })

-- ── Bufory ───────────────────────────────────────────────────
map("n", "<Tab>", "<cmd>bnext<CR>", { desc = "Następny bufor" })
map("n", "<S-Tab>", "<cmd>bprev<CR>", { desc = "Poprzedni bufor" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Zamknij bufor" })

-- ── Schowek ──────────────────────────────────────────────────
map({ "n", "v" }, "<leader>y", '"+y', { desc = "Kopiuj do schowka" })
map({ "n", "v" }, "<leader>p", '"+p', { desc = "Wklej ze schowka" })

-- ── Visual mode ─────────────────────────
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Przesuń linię w dół" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Przesuń linię w górę" })

-- ── Neotree ──────────────────────────────────────────────────
-- map("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file explorer" })
-- map("n", "<leader>o", "<cmd>Neotree focus<CR>", { desc = "Focus file explorer" })
-- map("n", "<leader>ef", "<cmd>Neotree reveal<CR>", { desc = "Reveal aktualny plik" })

-- Mini Files
map("n", "<leader>e", function()
	local mf = require("mini.files")
	if not mf.close() then
		mf.open()
	end
end, { desc = "Toggle file explorer" })

-- ── Telescope ────────────────────────────────────────────────
-- lazy require — telescope jest wymagany dopiero przy naciśnięciu skrótu
map("n", "<leader>ff", function()
	require("telescope.builtin").find_files()
end, { desc = "Szukaj plików" })
map("n", "<leader>fg", function()
	require("telescope.builtin").live_grep()
end, { desc = "Grep w plikach" })
map("n", "<leader>fb", function()
	require("telescope.builtin").buffers()
end, { desc = "Szukaj buforów" })
map("n", "<leader>fh", function()
	require("telescope.builtin").help_tags()
end, { desc = "Szukaj helpa" })

-- ── Autocmds ─────────────────────────────────────────────────

-- Podświetl tekst po yankowaniu
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Podświetl po yanku",
	callback = function()
		vim.highlight.on_yank({ higroup = "IncSearch", timeout = 150 })
	end,
})

-- Usuń trailing whitespace przy zapisie
vim.api.nvim_create_autocmd("BufWritePre", {
	desc = "Usuń trailing whitespace",
	callback = function()
		local save = vim.fn.winsaveview()
		vim.cmd([[%s/\s\+$//e]])
		vim.fn.winrestview(save)
	end,
})
