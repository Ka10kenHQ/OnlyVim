vim.cmd("highlight clear")
vim.g.colors_name = "dusk"

local c = {
	bg = "#121214",
	bg_dark = "#161619",
	bg_light = "#1c1c20",
	selection = "#33333b",
	gray = "#6c6c78",
	gray_light = "#a0a0ac",
	fg = "#c9c9cf",

	green = "#9db39a",
	yellow = "#9db39a",
	amber = "#c8b88a",
	orange = "#a99bd1",
	blue = "#a290d6",
	teal = "#c4bcd9",
	purple = "#b9a9dc",

	hl = "#322b4d",

	diff_add = "#1c3320",
	diff_change = "#172c3a",
	diff_delete = "#2c2440",
	diff_text = "#24506a",
}

local groups = {
	-- editor
	Normal = { fg = c.fg, bg = c.bg },
	NormalNC = { link = "Normal" },
	NormalFloat = { fg = c.fg, bg = c.bg_dark },
	FloatBorder = { fg = c.gray, bg = c.bg_dark },
	FloatTitle = { fg = c.green, bg = c.bg_dark, bold = true },
	Cursor = { fg = c.bg, bg = c.fg },
	CursorLine = { bg = c.bg_light },
	CursorColumn = { link = "CursorLine" },
	ColorColumn = { bg = c.bg_light },
	LineNr = { fg = c.gray },
	CursorLineNr = { fg = c.yellow, bold = true },
	SignColumn = { bg = c.bg },
	FoldColumn = { fg = c.gray },
	Folded = { fg = c.gray_light, bg = c.bg_light },
	EndOfBuffer = { fg = c.bg },
	WinSeparator = { fg = c.selection },
	Visual = { bg = c.hl },
	Search = { fg = c.fg, bg = c.hl },
	IncSearch = { fg = c.bg, bg = c.blue, bold = true },
	CurSearch = { link = "IncSearch" },
	Substitute = { link = "IncSearch" },
	MatchParen = { fg = c.fg, bg = c.hl, bold = true },
	NonText = { fg = c.selection },
	Whitespace = { link = "NonText" },
	SpecialKey = { link = "NonText" },
	Directory = { fg = c.blue },
	Title = { fg = c.green, bold = true },
	ErrorMsg = { fg = c.orange, bold = true },
	WarningMsg = { fg = c.amber },
	ModeMsg = { fg = c.fg },
	MoreMsg = { fg = c.green },
	Question = { fg = c.green },

	-- menus and bars
	Pmenu = { fg = c.fg, bg = c.bg_dark },
	PmenuSel = { bg = c.selection, bold = true },
	PmenuSbar = { bg = c.bg_light },
	PmenuThumb = { bg = c.gray },
	StatusLine = { fg = c.fg, bg = c.bg_dark },
	StatusLineNC = { fg = c.gray, bg = c.bg_dark },
	TabLine = { fg = c.gray_light, bg = c.bg_dark },
	TabLineSel = { fg = c.fg, bg = c.bg, bold = true },
	TabLineFill = { bg = c.bg_dark },
	WildMenu = { link = "PmenuSel" },
	QuickFixLine = { bg = c.selection },

	-- syntax: plain text by default, few muted accents
	Comment = { fg = c.gray, italic = true },
	Constant = { fg = c.purple },
	String = { fg = c.green },
	Character = { fg = c.green },
	Number = { fg = c.purple },
	Boolean = { fg = c.purple },
	Identifier = { fg = c.fg },
	Function = { fg = c.fg, bold = true },
	Statement = { fg = c.blue },
	Keyword = { fg = c.blue },
	Operator = { fg = c.gray_light },
	PreProc = { fg = c.blue },
	Type = { fg = c.teal },
	Special = { fg = c.gray_light },
	Delimiter = { fg = c.gray_light },
	Underlined = { fg = c.blue, underline = true },
	Error = { fg = c.orange },
	Todo = { fg = c.amber, bold = true },

	-- treesitter and LSP (the rest fall back to the syntax groups)
	["@variable"] = { fg = c.fg },
	["@variable.builtin"] = { fg = c.fg, italic = true },
	["@variable.parameter"] = { fg = c.fg },
	["@variable.member"] = { fg = c.fg },
	["@property"] = { fg = c.fg },
	["@constructor"] = { fg = c.teal },
	["@type.builtin"] = { fg = c.teal },
	["@module"] = { fg = c.fg },
	["@function.builtin"] = { fg = c.fg },
	["@tag"] = { fg = c.blue },
	["@tag.attribute"] = { fg = c.fg },
	["@tag.delimiter"] = { fg = c.gray_light },
	["@lsp.type.parameter"] = { link = "@variable.parameter" },
	["@lsp.type.property"] = { link = "@property" },
	["@lsp.type.variable"] = {},

	-- diagnostics
	DiagnosticError = { fg = c.orange },
	DiagnosticWarn = { fg = c.amber },
	DiagnosticInfo = { fg = c.blue },
	DiagnosticHint = { fg = c.teal },
	DiagnosticOk = { fg = c.green },
	DiagnosticUnderlineError = { undercurl = true, sp = c.orange },
	DiagnosticUnderlineWarn = { undercurl = true, sp = c.amber },
	DiagnosticUnderlineInfo = { undercurl = true, sp = c.blue },
	DiagnosticUnderlineHint = { undercurl = true, sp = c.teal },
	DiagnosticUnderlineOk = { undercurl = true, sp = c.green },

	-- diff and git
	DiffAdd = { bg = c.diff_add },
	DiffChange = { bg = c.diff_change },
	DiffDelete = { bg = c.diff_delete },
	DiffText = { bg = c.diff_text },
	Added = { fg = c.green },
	Changed = { fg = c.blue },
	Removed = { fg = c.orange },
	GitSignsAdd = { fg = c.green },
	GitSignsChange = { fg = c.blue },
	GitSignsDelete = { fg = c.orange },

	-- spelling
	SpellBad = { undercurl = true, sp = c.orange },
	SpellCap = { undercurl = true, sp = c.amber },
	SpellRare = { undercurl = true, sp = c.purple },
	SpellLocal = { undercurl = true, sp = c.teal },
}

for name, opts in pairs(groups) do
	vim.api.nvim_set_hl(0, name, opts)
end

-- :terminal colors (the red slots use lavender)
local terminal = {
	c.bg, c.orange, c.green, c.yellow, c.blue, c.purple, c.teal, c.fg,
	c.gray, c.orange, c.green, c.yellow, c.blue, c.purple, c.teal, c.fg,
}
for i, color in ipairs(terminal) do
	vim.g["terminal_color_" .. (i - 1)] = color
end
