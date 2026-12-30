vim.api.nvim_create_autocmd({ "InsertEnter", "CmdlineEnter" }, {
	once = true,
	callback = function()
		vim.pack.add({
			{ src = "https://github.com/saghen/blink.lib" },
			{ src = "https://github.com/saghen/blink.cmp" },
		})

		require("blink.cmp").setup({
			keymap = { preset = "enter" },

			appearance = {
				nerd_font_variant = "mono",
			},

			completion = {
				documentation = { auto_show = false },
			},

			sources = {
				default = { "lsp", "path", "snippets", "buffer" },

				per_filetype = {
					sql = { "dadbod", "lsp" },
				},

				providers = {
					dadbod = { module = "vim_dadbod_completion.blink" },
					buffer = {
						min_keyword_length = 4, -- don't trigger early
						max_items = 5,
					},
					path = {
						min_keyword_length = 3,
					},
				},
			},

			fuzzy = {
				implementation = "rust",
			},
		})
	end,
})
