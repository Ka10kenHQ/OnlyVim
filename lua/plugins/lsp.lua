vim.pack.add({
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/williamboman/mason.nvim" },
	{ src = "https://github.com/williamboman/mason-lspconfig.nvim" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
})

require("mason").setup()

require("mason-tool-installer").setup({
	ensure_installed = {
		"lua-language-server",
		"gopls",
		"typescript-language-server",
		"pyright",
		"rust-analyzer",
		"stylua",
		"black",
		"prettier",
	},
	run_on_start = false,
})

vim.api.nvim_create_autocmd("LspAttach", {
	once = true,
	callback = function()
		vim.pack.add({ { src = "https://github.com/j-hui/fidget.nvim" } })
		require("fidget").setup({})
	end,
})

require("configs.lsp")
