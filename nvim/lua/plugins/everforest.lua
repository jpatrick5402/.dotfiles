-- Patrick Forge palette on an Everforest base: ink, cream, acid, coral.
local pf = {
	ink = "#1d2a24",
	ink_dark = "#121a17",
	ink_light = "#22302a",
	cream = "#f4f0e8",
	cream_dim = "#d8d2c2",
	acid = "#d9f95b",
	acid_dim = "#b8d94e",
	coral = "#ff765f",
	coral_dim = "#e05a44",
	muted = "#8fae94",
}

return {
	"neanias/everforest-nvim",
	version = false,
	lazy = false,
	priority = 1000,
	config = function()
		require("everforest").setup({
			background = "medium",
			italics = true,
			disable_italic_comments = false,
			on_highlights = function(hl, _)
				hl["@string.special.symbol.ruby"] = { link = "@field" }

				-- Editor chrome
				hl.Normal = { fg = pf.cream, bg = pf.ink }
				hl.NormalFloat = { fg = pf.cream, bg = pf.ink }
				hl.FloatBorder = { fg = pf.coral, bg = pf.ink }
				hl.CursorLine = { bg = pf.ink_light }
				hl.LineNr = { fg = pf.muted }
				hl.CursorLineNr = { fg = pf.acid, bold = true }
				hl.SignColumn = { bg = pf.ink }
				hl.Visual = { bg = "#3a4a2e" }
				hl.Search = { fg = pf.ink, bg = pf.acid }
				hl.IncSearch = { fg = pf.ink, bg = pf.coral }
				hl.CurSearch = { fg = pf.ink, bg = pf.coral }
				hl.MatchParen = { fg = pf.acid, bold = true, underline = true }
				hl.StatusLine = { fg = pf.cream, bg = pf.ink }
				hl.StatusLineNC = { fg = pf.muted, bg = pf.ink }
				hl.Pmenu = { fg = pf.cream, bg = pf.ink }
				hl.PmenuSel = { fg = pf.ink, bg = pf.acid }
				hl.WildMenu = { fg = pf.ink, bg = pf.acid }
				hl.TabLineSel = { fg = pf.ink, bg = pf.coral, bold = true }
				hl.WinSeparator = { fg = pf.ink, bg = pf.ink }

				-- Syntax: coral for structure, acid for names/values
				hl.Keyword = { fg = pf.coral, italic = true }
				hl.Statement = { fg = pf.coral }
				hl.Conditional = { fg = pf.coral, italic = true }
				hl.Repeat = { fg = pf.coral, italic = true }
				hl.Operator = { fg = pf.coral_dim }
				hl.Function = { fg = pf.acid_dim }
				hl["@function"] = { fg = pf.acid_dim }
				hl["@function.call"] = { fg = pf.acid_dim }
				hl["@method"] = { fg = pf.acid_dim }
				hl.Type = { fg = pf.coral }
				hl["@type"] = { fg = pf.coral }
				hl.Constant = { fg = pf.coral }
				hl.Number = { fg = pf.coral }
				hl.Boolean = { fg = pf.coral, bold = true }
				hl.String = { fg = "#a8c686" }
				hl.Character = { fg = "#a8c686" }
				hl.Comment = { fg = pf.muted, italic = true }
				hl.Todo = { fg = pf.ink, bg = pf.acid, bold = true }
				hl["@variable"] = { fg = pf.cream }
				hl["@property"] = { fg = pf.cream_dim }
				hl["@field"] = { fg = pf.cream_dim }
				hl["@parameter"] = { fg = pf.cream, italic = true }
				hl["@punctuation.bracket"] = { fg = pf.cream_dim }
				hl["@tag"] = { fg = pf.coral }
				hl["@tag.attribute"] = { fg = pf.acid_dim }

				-- Markdown / prose
				hl["@markup.heading.1"] = { fg = pf.coral, bold = true }
				hl["@markup.heading.2"] = { fg = pf.acid_dim, bold = true }
				hl["@markup.heading.3"] = { fg = pf.coral, bold = true }
				hl["@markup.heading"] = { fg = pf.coral, bold = true }
				hl["@markup.link"] = { fg = pf.acid_dim, underline = true }
				hl["@markup.link.url"] = { fg = pf.acid_dim, underline = true }
				hl["@markup.raw"] = { fg = pf.cream_dim, bg = pf.ink_light }
				hl["@markup.strong"] = { fg = pf.cream, bold = true }
				hl["@markup.italic"] = { fg = pf.cream_dim, italic = true }
				hl["@markup.list"] = { fg = pf.coral }

				-- Diagnostics and git
				hl.DiagnosticError = { fg = pf.coral }
				hl.DiagnosticWarn = { fg = pf.acid }
				hl.DiagnosticInfo = { fg = pf.cream_dim }
				hl.DiagnosticHint = { fg = pf.muted }
				hl.GitSignsAdd = { fg = pf.acid_dim }
				hl.GitSignsChange = { fg = pf.coral_dim }
				hl.GitSignsDelete = { fg = pf.coral }
				hl.DiffAdd = { bg = "#2a3a22" }
				hl.DiffDelete = { bg = "#3d2620" }
				hl.DiffChange = { bg = pf.ink_light }
				hl.DiffText = { bg = "#4a3a28" }

				-- No grey anywhere: remaining chrome gets ink/sage/cream
				hl.NormalNC = { fg = pf.cream_dim, bg = pf.ink }
				hl.NonText = { fg = pf.ink_light }
				hl.SpecialKey = { fg = pf.muted }
				hl.Folded = { fg = pf.muted, bg = pf.ink_light }
				hl.FoldColumn = { fg = pf.muted, bg = pf.ink }
				hl.EndOfBuffer = { fg = pf.ink, bg = pf.ink }
				hl.Conceal = { fg = pf.muted }
				hl.Directory = { fg = pf.acid_dim }
				hl.Title = { fg = pf.coral, bold = true }
				hl.MoreMsg = { fg = pf.acid_dim }
				hl.Question = { fg = pf.acid_dim }
				hl.WarningMsg = { fg = pf.coral }
				hl.ErrorMsg = { fg = pf.coral, bold = true }
				hl.QuickFixLine = { bg = pf.ink_light }
				hl.CursorColumn = { bg = pf.ink_light }
				hl.ColorColumn = { bg = pf.ink_light }
				hl.SpellBad = { sp = pf.coral, undercurl = true }
				hl.SpellCap = { sp = pf.acid_dim, undercurl = true }
				hl.PmenuThumb = { bg = pf.muted }
				hl.PmenuSbar = { bg = pf.ink_light }
				hl.Whitespace = { fg = pf.ink_light }
				hl.IndentBlanklineChar = { fg = pf.ink_light }
				hl.IblIndent = { fg = pf.ink_light }
				hl.IblScope = { fg = pf.coral_dim }

				-- Neo-tree and centered-prose padding
				hl.NeoTreeNormal = { fg = pf.cream_dim, bg = pf.ink }
				hl.NeoTreeNormalNC = { fg = pf.muted, bg = pf.ink }
				hl.NeoTreeDirectoryName = { fg = pf.acid_dim }
				hl.NeoTreeDirectoryIcon = { fg = pf.coral }
				hl.NeoTreeRootName = { fg = pf.coral, bold = true }
				hl.NeoTreeCursorLine = { bg = pf.ink_light }
				hl.NoNeckPainBackground = { bg = pf.ink }
				hl.NeoTreeEndOfBuffer = { fg = pf.ink, bg = pf.ink }
				hl.NeoTreeWinSeparator = { fg = pf.ink, bg = pf.ink }
				hl.NeoTreeTabActive = { fg = pf.cream, bg = pf.ink }
				hl.NeoTreeTabInactive = { fg = pf.muted, bg = pf.ink }
				hl.NeoTreeTabSeparatorActive = { fg = pf.ink, bg = pf.ink }
				hl.NeoTreeTabSeparatorInactive = { fg = pf.ink, bg = pf.ink }
				hl.StartupBackground = { bg = pf.ink }
			end,
		})
	end,
}
