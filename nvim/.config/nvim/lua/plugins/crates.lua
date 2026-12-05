return {
	"saecki/crates.nvim",
	event = {
		event = { "BufReadPre", "BufNewFile" },
		pattern = "Cargo.toml",
	},
	opts = {
		lsp = {
			enabled = true,
			actions = true,
			completion = true,
			hover = true,
		},
	},
}
