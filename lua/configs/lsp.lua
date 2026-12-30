vim.diagnostic.config({
	virtual_text = true,
	virtual_lines = false,
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.workspace.didChangeWatchedFiles.dynamicRegistration = false

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf

		vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr })
		vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buffer = bufnr })
		vim.keymap.set("n", "gT", vim.lsp.buf.type_definition, { buffer = bufnr })
		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr })
		vim.keymap.set("n", "<space>cr", vim.lsp.buf.rename, { buffer = bufnr })
		vim.keymap.set("n", "<space>ca", vim.lsp.buf.code_action, { buffer = bufnr })

		-- vim.lsp.inlay_hint.enable(true)
	end,
})

vim.lsp.config("clangd", {
	capabilities = capabilities
})

vim.lsp.config("lua_ls", {
	capabilities = capabilities,
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("lua", true),
				checkThirdParty = false,
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

vim.lsp.config("gopls", {
	capabilities = capabilities,
	settings = {
		gopls = {
			hints = {
				assignVariableTypes = true,
				compositeLiteralFields = true,
				compositeLiteralTypes = true,
				constantValues = true,
				functionTypeParameters = true,
				parameterNames = true,
				rangeVariableTypes = true,
			},
		},
	},
})


vim.lsp.config("html", {
	capabilities = capabilities
})

vim.lsp.config("ts_ls", {
	capabilities = capabilities,
	single_file_support = false,
})

vim.lsp.config("pyright", {
	capabilities = capabilities,
})

vim.lsp.config("rust_analyzer", {
	capabilities = capabilities,
	settings = {
		["rust-analyzer"] = {
			files = {
				excludeDirs = { "target" },
			},
		},
	},
})

vim.lsp.config("roslyn", {
	capabilities = capabilities,
	cmd = { "roslyn-language-server", "--stdio" },

	on_attach = function()
		print("Roslyn attached")
	end,

	-- settings = {
	-- 	["csharp|inlay_hints"] = {
	-- 		csharp_enable_inlay_hints_for_implicit_object_creation = true,
	-- 		csharp_enable_inlay_hints_for_implicit_variable_types = true,
	-- 	},
	-- 	["csharp|code_lens"] = {
	-- 		dotnet_enable_references_code_lens = true,
	-- 		dotnet_enable_tests_code_lens = true,
	-- 	},
	-- 	["csharp|symbol_search"] = {
	-- 		dotnet_search_reference_assemblies = true,
	-- 	}
	-- },

	-- flags = {
	-- 	debounce_text_changes = 150,
	-- },
})

vim.lsp.config("svelte", {
	capabilities = capabilities
})

local lsp_by_ft = {
	lua = { "lua_ls" },
	go = { "gopls" },
	javascript = { "ts_ls" },
	typescript = { "ts_ls" },
	javascriptreact = { "ts_ls" },
	typescriptreact = { "ts_ls" },
	python = { "pyright" },
	rust = { "rust_analyzer" },
	cs = { "roslyn" },
	typst = { "tinymist" },
	svelte = { "svelte" },
	c = { "clangd" },
	cpp = { "clangd" },
	html = { "html" },
}

vim.api.nvim_create_autocmd("FileType", {
	callback = function(args)
		local ft = args.match
		local servers = lsp_by_ft[ft]
		if not servers then return end

		for _, server in ipairs(servers) do
			vim.lsp.enable(server)
		end
	end,
})
