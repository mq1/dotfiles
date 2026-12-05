return {
	"neovim/nvim-lspconfig",
	config = function()
		vim.lsp.enable({ "lua_ls", "rust_analyzer" })
		vim.lsp.inlay_hint.enable()

		vim.diagnostic.config({
			virtual_text = true,
		})
	end,
}
