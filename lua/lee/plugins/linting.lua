return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			javascript = { "eslint_d" },
			typescript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			svelte = { "eslint_d" },
			go = { "golangcilint" },
		}

		local eslint_configs = {
			"eslint.config.js",
			"eslint.config.mjs",
			"eslint.config.cjs",
			"eslint.config.ts",
			".eslintrc",
			".eslintrc.js",
			".eslintrc.cjs",
			".eslintrc.json",
			".eslintrc.yml",
			".eslintrc.yaml",
		}

		vim.keymap.set("n", "<leader>l", function()
			local linters = lint.linters_by_ft[vim.bo.filetype]
			if not linters then
				vim.notify("No linter configured for " .. vim.bo.filetype, vim.log.levels.WARN)
				return
			end
			-- eslint errors out without a config, so skip it in biome-only projects
			if linters[1] == "eslint_d" and not vim.fs.find(eslint_configs, { upward = true, path = vim.fn.expand("%:p:h") })[1] then
				vim.notify("No ESLint config found for this project", vim.log.levels.WARN)
				return
			end
			lint.try_lint()
		end, { desc = "Lint current file" })
	end,
}
