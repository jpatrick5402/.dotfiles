return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		require("lualine").setup({
			options = {
				icons_enabled = true,
				theme = {
				normal = {
					a = { fg = "#18231f", bg = "#d9f95b", gui = "bold" },
					b = { fg = "#f4f0e8", bg = "#1d2a24" },
					c = { fg = "#c9c4b8", bg = "#1d2a24" },
				},
				insert = { a = { fg = "#18231f", bg = "#ff765f", gui = "bold" } },
				visual = { a = { fg = "#18231f", bg = "#ff765f", gui = "bold" } },
				replace = { a = { fg = "#18231f", bg = "#ff765f", gui = "bold" } },
				inactive = {
					a = { fg = "#7d8b82", bg = "#1d2a24" },
					b = { fg = "#7d8b82", bg = "#1d2a24" },
					c = { fg = "#7d8b82", bg = "#1d2a24" },
				},
			},
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = {},
					winbar = {},
				},
				ignore_focus = {},
				always_divide_middle = true,
				always_show_tabline = true,
				globalstatus = false,
				refresh = {
					statusline = 1000,
					tabline = 1000,
					winbar = 1000,
					refresh_time = 16, -- ~60fps
					events = {
						"WinEnter",
						"BufEnter",
						"BufWritePost",
						"SessionLoadPost",
						"FileChangedShellPost",
						"VimResized",
						"Filetype",
						"CursorMoved",
						"CursorMovedI",
						"ModeChanged",
					},
				},
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { "filename" },
				lualine_x = { "encoding", "fileformat", "filetype" },
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
			tabline = {},
			winbar = {},
			inactive_winbar = {},
			extensions = {},
		})
	end,
}
