vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
})

-- Szybki podgląd błędu pod kursorem (jak w filmie: 'gl')
vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Pokaż błąd" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Poprzedni błąd" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Następny błąd" })

-- ── LspAttach — autocomplete + keymaps ───────────────────────
-- Dokładnie jak w filmie: enable completion z autotrigger
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

		-- Natywny autocomplete przez LSP (autotrigger = odpala się automatycznie)
		if client:supports_method("textDocument/completion") then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end

		-- Keymaps LSP
		local map = vim.keymap.set
		local opts = function(desc)
			return { buffer = ev.buf, desc = desc }
		end

		map("n", "gd", vim.lsp.buf.definition, opts("Idź do definicji"))
		map("n", "gD", vim.lsp.buf.declaration, opts("Idź do deklaracji"))
		map("n", "gr", vim.lsp.buf.references, opts("Referencje"))
		map("n", "gi", vim.lsp.buf.implementation, opts("Implementacja"))
		map("n", "K", vim.lsp.buf.hover, opts("Hover docs"))
		map("n", "<C-s>", vim.lsp.buf.signature_help, opts("Signature help"))
		map("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename"))
		map("n", "<leader>ca", vim.lsp.buf.code_action, opts("Code action"))
		map("n", "<leader>f", function()
			vim.lsp.buf.format({ async = true })
		end, opts("Formatuj"))
	end,
})

vim.lsp.config("lua_ls", {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = { ".luarc.json", ".luarc.jsonc", ".git" },
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			workspace = {
				checkThirdParty = false,
				library = vim.api.nvim_get_runtime_file("", true),
			},
			diagnostics = {
				globals = { "vim" },
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

vim.lsp.enable({ "lua_ls" })

vim.lsp.config("basedpyright", {
	cmd = { "basedpyright-langserver", "--stdio" },
	filetypes = { "python" },
	root_markers = {
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		"Pipfile",
		"pyrightconfig.json",
		".git",
	},
	settings = {
		basedpyright = {
			analysis = {
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
				diagnosticMode = "openFilesOnly", -- "workspace"
				typeCheckingMode = "standard", -- "off" | "basic" | "standard" | "strict"
			},
		},
	},
})

vim.lsp.enable({ "basedpyright" })
