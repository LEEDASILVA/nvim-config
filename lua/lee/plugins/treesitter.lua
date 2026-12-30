return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main", -- the old master branch does not work with nvim 0.12+
	lazy = false, -- the main branch does not support lazy-loading
	build = ":TSUpdate",
	dependencies = {
		-- close and rename html/jsx tags automatically
		{ "windwp/nvim-ts-autotag", opts = {} },
	},
	config = function()
		-- ensure these language parsers are installed (needs the tree-sitter cli)
		require("nvim-treesitter").install({
			"json",
			"javascript",
			"typescript",
			"tsx",
			"yaml",
			"html",
			"css",
			"prisma",
			"markdown",
			"markdown_inline",
			"svelte",
			"graphql",
			"bash",
			"lua",
			"vim",
			"dockerfile",
			"gitignore",
			"query",
			"vimdoc",
			"c",
		})

		-- enable syntax highlighting and indentation when a parser is available
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("UserTreesitter", {}),
			callback = function(ev)
				if not pcall(vim.treesitter.start, ev.buf) then
					return
				end
				local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
				if vim.treesitter.query.get(lang, "indents") then
					vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})

		-- incremental selection, using nvim's built-in an/in node selection
		vim.keymap.set("n", "<C-space>", "van", { remap = true, desc = "Select treesitter node" })
		vim.keymap.set("x", "<C-space>", "an", { remap = true, desc = "Expand node selection" })
		vim.keymap.set("x", "<bs>", "in", { remap = true, desc = "Shrink node selection" })
	end,
}
