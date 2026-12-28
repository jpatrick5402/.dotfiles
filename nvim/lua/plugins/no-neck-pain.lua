return {
	{
		"shortcuts/no-neck-pain.nvim",
		version = "*",
		lazy = false,
		keys = {
			{ "<leader>z", ":NoNeckPain<CR>", desc = "Toggle centered text", silent = true },
		},
		opts = {
			width = 110,
			autocmds = {
				enableOnVimEnter = false,
				enableOnTabEnter = false,
			},
			buffers = {
			colors = {
				background = "#1d2a24",
				blend = 0,
			},
			wo = {
				number = false,
				relativenumber = false,
				signcolumn = "no",
				cursorline = false,
				fillchars = "eob: ",
			},
		},
		integrations = {
				NeoTree = {
					position = "left",
					reopen = true,
				},
			},
		},
		config = function(_, opts)
			require("no-neck-pain").setup(opts)
			-- Center prose automatically; code stays full width.
			vim.api.nvim_create_autocmd("FileType", {
				pattern = { "markdown", "text" },
				callback = function()
					vim.defer_fn(function()
						if not (_G.NoNeckPain.state and _G.NoNeckPain.state.enabled) then
							vim.cmd("NoNeckPain")
						end
					end, 50)
				end,
			})
		end,
	},
}
