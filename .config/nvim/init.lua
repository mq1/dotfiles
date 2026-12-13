-- Faster startup
vim.loader.enable()

-- Globals and options
do
	vim.g.mapleader = " " -- Set leader key to space
	vim.g.maplocalleader = " " -- Set local leader key to space
	vim.g.loaded_netrw = 1 -- Explicitly disable netrw
	vim.g.loaded_netrwPlugin = 1 -- Explicitly disable netrw
	vim.g.loaded_nvim_dir_plugin = 1 -- Explicitly disable dir plugin

	vim.o.number = true -- Show current line number
	vim.o.relativenumber = true -- Show relative line numbers
	vim.o.expandtab = true -- Use spaces instead of tabs
	vim.o.tabstop = 4 -- 1 tab = 4 spaces
	vim.o.shiftwidth = 4 -- Indentation width
	vim.o.cursorline = true -- Highlight current line
	vim.o.cmdheight = 0 -- Hide command line when idle
	vim.o.showbreak = " ↪ " -- Wrapped line indicator
	vim.o.undofile = true -- Persistent undo history
	vim.o.signcolumn = "yes" -- Always show sign column
	vim.o.ignorecase = true -- Case-insensitive search
	vim.o.smartcase = true -- Case-sensitive search if any caps
	vim.o.swapfile = false -- Disable swap files
	vim.o.scrolloff = 8 -- Lines of context
	vim.o.title = true -- Enable custom window title

	-- Kinda slow
	vim.schedule(function()
		vim.o.spelllang = "en,it" -- Set up spell check (English and Italian)
		vim.o.spell = true -- Enable spell check
		vim.o.clipboard = "unnamedplus" -- Sync with system clipboard
	end)
end

-- Keymaps
do
	-- nvim
	vim.keymap.set("n", "<Esc>", "<Cmd>nohlsearch<CR>", { desc = "Clear highlights on search" })
	vim.keymap.set("n", "<Leader><Leader>", "<C-^>", { desc = "Alternate buffer" })

	-- mini
	vim.keymap.set("n", "<Leader>f", "<Cmd>Pick files<CR>", { desc = "Find file" })
	vim.keymap.set("n", "<Leader>b", "<Cmd>Pick buffers<CR>", { desc = "Find buffer" })
	vim.keymap.set("n", "<Leader>g", "<Cmd>Pick grep_live<CR>", { desc = "Find text" })
	vim.keymap.set("n", "<Leader>d", "<Cmd>Pick diagnostic<CR>", { desc = "Diagnostics" })

	-- oil
	vim.keymap.set("n", "-", "<Cmd>Oil<CR>", { desc = "Explore files" })
end

-- Autocmds
do
	-- Show cmdline when recording
	vim.api.nvim_create_autocmd("RecordingEnter", {
		callback = function()
			vim.o.cmdheight = 1
		end,
	})
	vim.api.nvim_create_autocmd("RecordingLeave", {
		callback = function()
			vim.o.cmdheight = 0
		end,
	})
end

-- Plugins (eager)
do
	vim.pack.add({
		"https://github.com/sainnhe/gruvbox-material",
		"https://github.com/nvim-mini/mini.nvim",
		"https://github.com/stevearc/oil.nvim",
	}, { confirm = false })

	vim.g.gruvbox_material_better_performance = 1
	vim.cmd.colorscheme("gruvbox-material")

	require("mini.icons").setup()
	require("mini.statusline").setup()
	require("oil").setup()

	vim.schedule(function()
		require("mini.notify").setup()
		require("mini.git").setup()
		require("mini.diff").setup({ view = { style = "sign" } })
		require("mini.indentscope").setup()
		require("mini.cursorword").setup()
		require("mini.pick").setup()
		require("mini.extra").setup()
		require("mini.pairs").setup()
	end)
end

-- Plugins (deferred)
vim.schedule(function()
	vim.pack.add({
		"https://github.com/arborist-ts/arborist.nvim",
		{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
		"https://github.com/neovim/nvim-lspconfig",
		"https://github.com/stevearc/conform.nvim",
		"https://github.com/saecki/crates.nvim",
		"https://github.com/folke/which-key.nvim",
	}, { confirm = false })

	require("arborist").setup({
		prefer_wasm = false,
		automatic_install = false,
		install_popular = false,
		ensure_installed = {
			-- config
			"json",
			"toml",
			"yaml",

			-- langs
			"rust",
			"lua",
			"bash",
			"zsh",

			-- web
			"html",
			"css",
			"javascript",
		},
	})

	require("blink.cmp").setup({
		signature = {
			enabled = true,
		},
	})

	vim.lsp.enable({ "lua_ls", "rust_analyzer" })
	vim.lsp.inlay_hint.enable()
	vim.diagnostic.config({ virtual_text = true })

	require("conform").setup({
		formatters_by_ft = {
			lua = { "stylua" },
			rust = { "rustfmt" },
			toml = { "taplo" },
			sh = { "shfmt" },
		},
		format_on_save = {
			timeout_ms = 500,
			lsp_format = "fallback",
		},
	})

	require("crates").setup({
		lsp = {
			enabled = true,
			actions = true,
			completion = true,
			hover = true,
		},
	})

	require("which-key").setup({
		preset = "helix",
	})
end)
