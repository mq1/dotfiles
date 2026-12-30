-- Faster startup
vim.loader.enable()

-- Globals and options
do
	vim.g.mapleader = " " -- Set leader key to space
	vim.g.maplocalleader = " " -- Set local leader key to space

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
	vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
	vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
	vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
	vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
	vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })

	-- oil
	vim.keymap.set("n", "-", "<Cmd>Oil<CR>", { desc = "Explore files" })

	-- snacks
	vim.keymap.set("n", "<Leader>f", "<Cmd>lua Snacks.picker.files()<CR>", { desc = "Find file" })
	vim.keymap.set("n", "<Leader>b", "<Cmd>lua Snacks.picker.buffers()<CR>", { desc = "Find buffer" })
	vim.keymap.set("n", "<Leader>g", "<Cmd>lua Snacks.picker.grep()<CR>", { desc = "Find text" })
	vim.keymap.set("n", "<Leader>d", "<Cmd>lua Snacks.picker.diagnostics()<CR>", { desc = "Diagnostics" })
	vim.keymap.set("n", "<Leader>t", "<Cmd>lua Snacks.terminal.toggle()<CR>", { desc = "Toggle terminal" })
	vim.keymap.set("n", "<Leader>l", "<Cmd>lua Snacks.lazygit.open()<CR>", { desc = "Lazygit" })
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
	vim.api.nvim_create_autocmd("PackChanged", {
		callback = function(ev)
			if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
				if not ev.data.active then
					vim.cmd.packadd("nvim-treesitter")
				end
				vim.cmd("TSUpdate")
			end
		end,
	})

	vim.pack.add({
		"https://github.com/sainnhe/gruvbox-material",
		"https://github.com/nvim-mini/mini.nvim",
		"https://github.com/stevearc/oil.nvim",
		"https://github.com/nvim-treesitter/nvim-treesitter",
	}, { confirm = false })

	vim.g.gruvbox_material_better_performance = 1
	vim.cmd.colorscheme("gruvbox-material")

	require("mini.icons").setup()
	require("mini.statusline").setup()
	require("oil").setup()

	local parsers = { "rust", "html", "css", "javascript" }
	require("nvim-treesitter").install(parsers)

	vim.api.nvim_create_autocmd("FileType", {
		pattern = "*",
		callback = function(ev)
			if pcall(vim.treesitter.start, ev.buf) then
				vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end,
	})
end

-- Plugins (deferred)
vim.schedule(function()
	require("mini.notify").setup()
	require("mini.git").setup()
	require("mini.diff").setup({ view = { style = "sign" } })
	require("mini.cursorword").setup()
	require("mini.pairs").setup()

	vim.pack.add({
		"https://github.com/folke/snacks.nvim",
		{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
		"https://github.com/neovim/nvim-lspconfig",
		"https://github.com/stevearc/conform.nvim",
		"https://github.com/saecki/crates.nvim",
		"https://github.com/folke/which-key.nvim",
	}, { confirm = false })

	require("snacks").setup({
		indent = { chunk = { enabled = true } },
	})

	Snacks.indent.enable()

	require("blink.cmp").setup({
		signature = {
			enabled = true,
		},
	})

	-- LSP
	vim.lsp.config("rust_glancer", {
		init_options = {
			diagnostics = {
				onSave = true,
			},
		},
	})
	vim.lsp.enable({ "lua_ls", "rust_glancer", "slint_lsp" })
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
