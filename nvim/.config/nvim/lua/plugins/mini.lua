return {
	"nvim-mini/mini.nvim",
	priority = 90,
	lazy = false,
	config = function()
		require("mini.icons").setup()
		require("mini.notify").setup()
		require("mini.git").setup()
		require("mini.diff").setup({ view = { style = "sign" } })
		require("mini.statusline").setup()
		require("mini.pairs").setup()
		require("mini.indentscope").setup()
		require("mini.cursorword").setup()
		require("mini.pick").setup()
		require("mini.extra").setup()
	end,
	keys = {
		{ "<Leader>f", "<Cmd>Pick files<CR>", desc = "Find file" },
		{ "<Leader>b", "<Cmd>Pick buffers<CR>", desc = "Find buffer" },
		{ "<Leader>g", "<Cmd>Pick grep_live<CR>", desc = "Find text" },
		{ "<Leader>d", "<Cmd>Pick diagnostic<CR>", desc = "Diagnostics" },
	},
}
