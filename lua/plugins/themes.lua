vim.pack.add({
	{ src = "https://github.com/vague-theme/vague.nvim" },
	{ src = "https://github.com/tanvirtin/monokai.nvim" },
	{ src = "https://github.com/xero/miasma.nvim" }
})

local theme_configs = require("configs.theme")

local M = {}

function M.vague()
	require("vague").setup()
	theme_configs.vague()
end

function M.monokai()
	theme_configs.monokai()
end

function M.miasma()
	theme_configs.miasma()
end

vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		vim.cmd.colorscheme("dusk")
	end,
})

return M
