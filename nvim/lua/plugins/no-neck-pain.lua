return {
	{
		"shortcuts/no-neck-pain.nvim",
		version = "*",
		lazy = false,
		keys = {
			{ "<leader>z", ":NoNeckPain<CR>", desc = "Toggle centered text", silent = true },
		},
		opts = {
			width = 100,
			autocmds = {
				enableOnVimEnter = false,
				enableOnTabEnter = false,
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
