-- Patrick Forge palette on an Everforest base: ink, cream, acid, coral.
local pf = {
	ink = "#1d2a24",
	ink_dark = "#121a17",
	ink_light = "#22302a",
	cream = "#f4f0e8",
	cream_dim = "#c9c4b8",
	acid = "#d9f95b",
	acid_dim = "#b8d94e",
	coral = "#ff765f",
	coral_dim = "#e05a44",
	muted = "#7d8b82",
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
				hl.NormalFloat = { fg = pf.cream, bg = pf.ink_dark }
				hl.FloatBorder = { fg = pf.coral, bg = pf.ink_dark }
				hl.CursorLine = { bg = pf.ink_light }
				hl.LineNr = { fg = pf.muted }
				hl.CursorLineNr = { fg = pf.acid, bold = true }
				hl.SignColumn = { bg = pf.ink }
				hl.Visual = { bg = "#3a4a2e" }
				hl.Search = { fg = pf.ink, bg = pf.acid }
				hl.IncSearch = { fg = pf.ink, bg = pf.coral }
				hl.CurSearch = { fg = pf.ink, bg = pf.coral }
				hl.MatchParen = { fg = pf.acid, bold = true, underline = true }
				hl.StatusLine = { fg = pf.cream, bg = pf.ink_dark }
				hl.StatusLineNC = { fg = pf.muted, bg = pf.ink_dark }
				hl.Pmenu = { fg = pf.cream, bg = pf.ink_dark }
				hl.PmenuSel = { fg = pf.ink, bg = pf.acid }
				hl.WildMenu = { fg = pf.ink, bg = pf.acid }
				hl.TabLineSel = { fg = pf.ink, bg = pf.coral, bold = true }
				hl.WinSeparator = { fg = pf.ink_light }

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
				hl["@markup.raw"] = { fg = pf.cream_dim, bg = pf.ink_dark }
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

				-- Neo-tree and centered-prose padding
				hl.NeoTreeNormal = { fg = pf.cream_dim, bg = pf.ink_dark }
				hl.NeoTreeNormalNC = { fg = pf.muted, bg = pf.ink_dark }
				hl.NeoTreeDirectoryName = { fg = pf.acid_dim }
				hl.NeoTreeDirectoryIcon = { fg = pf.coral }
				hl.NeoTreeRootName = { fg = pf.coral, bold = true }
				hl.NeoTreeCursorLine = { bg = pf.ink_light }
				hl.NoNeckPainBackground = { bg = pf.ink_dark }
			end,
		})
	end,
}
