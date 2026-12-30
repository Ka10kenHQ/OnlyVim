vim.schedule(function()
	vim.pack.add({ { src = "https://github.com/tpope/vim-fugitive" } })
end)

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
	once = true,
	callback = vim.schedule_wrap(function()
		vim.pack.add({
			{ src = "https://github.com/lewis6991/gitsigns.nvim" },
			{ src = "https://github.com/akinsho/git-conflict.nvim" },
		})

		require("gitsigns").setup({
			signs = {
				add = { text = "+" },
				change = { text = "~" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
		})

		require("git-conflict").setup({})

		-- the first buffer was read before git-conflict loaded
		vim.cmd("GitConflictRefresh")
	end),
})
