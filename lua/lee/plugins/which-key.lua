-- shows available keymaps in a popup after pressing <leader> (or any prefix)
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		spec = {
			{ "<leader>c", group = "code / cheat sheet" },
			{ "<leader>e", group = "explorer" },
			{ "<leader>f", group = "find" },
			{ "<leader>h", group = "git hunks" },
			{ "<leader>m", group = "format / markdown" },
			{ "<leader>n", group = "no highlight" },
			{ "<leader>r", group = "rename / restart" },
			{ "<leader>s", group = "splits" },
			{ "<leader>t", group = "tabs" },
			{ "<leader>w", group = "window / session" },
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Buffer-local keymaps",
		},
	},
}
