-- ============================================================
--  plugins/mini.lua
--  mini.nvim — używamy tylko potrzebnych modułów
-- ============================================================

vim.pack.add({
	{ src = "https://github.com/echasnovski/mini.nvim" },
})

-- Autopairs — automatyczne zamykanie nawiasów i cudzysłowów
local ok_pairs, mini_pairs = pcall(require, "mini.pairs")
if ok_pairs then
	mini_pairs.setup()
end

-- Surround — ds, cs, ys itp.
local ok_surround, mini_surround = pcall(require, "mini.surround")
if ok_surround then
	mini_surround.setup()
end

-- Komentarze — gcc / gc w visual
local ok_comment, mini_comment = pcall(require, "mini.comment")
if ok_comment then
	mini_comment.setup()
end

-- Statusline
local ok_statusline, mini_statusline = pcall(require, "mini.statusline")
if ok_statusline then
	mini_statusline.setup({ use_icons = true })
end

-- Mini files
local ok_files, mini_files = pcall(require, "mini.files")
if ok_files then
	mini_files.setup({
		mappings = {
			go_in_plus = "<CR>",
		},
		windows = {
			preview = true,
			width_focus = 30,
			width_preview = math.floor(vim.o.columns * 0.6),
		},
	})
end
