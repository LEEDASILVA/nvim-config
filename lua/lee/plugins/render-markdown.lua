return {
	-- renders markdown (headings, code blocks, tables, checkboxes...) directly in the buffer
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = { "markdown" },
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
			"nvim-tree/nvim-web-devicons",
		},
		opts = {
			-- show raw markdown on the cursor line while editing
			anti_conceal = { enabled = true },
		},
		keys = {
			{ "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Markdown Render Toggle" },
			{ "<leader>ms", "<cmd>RenderMarkdown disable<cr>", ft = "markdown", desc = "Markdown Render Stop" },
		},
	},
	-- renders images and mermaid diagrams inline (kitty graphics protocol, mermaid needs `mmdc`)
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			image = {
				enabled = true,
				doc = {
					inline = true,
					float = true,
				},
				convert = {
					-- puppeteer-config.json disables chrome's sandbox, which ubuntu's apparmor blocks
					mermaid = function()
						local theme = vim.o.background == "light" and "neutral" or "dark"
						local puppeteer = vim.fn.stdpath("config") .. "/puppeteer-config.json"
						return { "-p", puppeteer, "-i", "{src}", "-o", "{file}", "-b", "transparent", "-t", theme, "-s", "{scale}" }
					end,
				},
			},
		},
	},
}
