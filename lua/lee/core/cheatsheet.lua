local M = {}

local file = vim.fn.stdpath("config") .. "/cheatsheets/nvim-cheatsheet.md"

-- open the cheat sheet in a floating window, rendered as markdown
function M.open(lnum)
	local buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.fn.readfile(file))
	vim.bo[buf].modifiable = false
	vim.bo[buf].bufhidden = "wipe"

	local width = math.floor(vim.o.columns * 0.8)
	local height = math.floor(vim.o.lines * 0.8)
	local win = vim.api.nvim_open_win(buf, true, {
		style = "minimal",
		relative = "editor",
		width = width,
		height = height,
		row = math.floor((vim.o.lines - height) / 2),
		col = math.floor((vim.o.columns - width) / 2),
		border = "rounded",
		title = " Cheat Sheet  (/ search · <leader>fk fuzzy · q close) ",
		title_pos = "center",
	})
	vim.wo[win].spell = false
	vim.wo[win].list = false
	vim.wo[win].cursorline = true

	-- set filetype after the window exists so render-markdown draws into it
	vim.bo[buf].filetype = "markdown"

	if lnum then
		vim.api.nvim_win_set_cursor(win, { lnum, 0 })
		vim.cmd("normal! zz")
	end

	for _, key in ipairs({ "q", "<Esc>" }) do
		vim.keymap.set("n", key, "<cmd>close<CR>", { buffer = buf, nowait = true })
	end
end

-- parse every table row into { section, key, action, lnum }
local function parse()
	local entries, section = {}, ""
	for lnum, line in ipairs(vim.fn.readfile(file)) do
		local heading = line:match("^##+%s+(.*)")
		if heading then
			section = heading
		elseif line:match("^|") and not line:match("^|%s*%-") then
			-- protect escaped pipes before splitting into cells
			local cells = {}
			for cell in line:gsub("\\|", "\0"):gmatch("|([^|]*)") do
				cell = vim.trim(cell:gsub("%z", "|"))
				if cell ~= "" then
					table.insert(cells, cell)
				end
			end
			-- skip header rows
			if #cells >= 2 and cells[1] ~= "Key" then
				table.insert(entries, {
					section = section,
					key = cells[1]:gsub("`", ""),
					action = cells[2],
					lnum = lnum,
				})
			end
		end
	end
	return entries
end

-- fuzzy search the cheat sheet with telescope, <CR> opens it at that row
function M.search()
	local pickers = require("telescope.pickers")
	local finders = require("telescope.finders")
	local conf = require("telescope.config").values
	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")
	local entry_display = require("telescope.pickers.entry_display")

	local displayer = entry_display.create({
		separator = "  ",
		items = { { width = 22 }, { width = 45 }, { remaining = true } },
	})

	pickers
		.new({}, {
			prompt_title = "Cheat Sheet",
			finder = finders.new_table({
				results = parse(),
				entry_maker = function(e)
					return {
						value = e,
						ordinal = e.key .. " " .. e.action .. " " .. e.section,
						display = function()
							return displayer({
								{ e.key, "TelescopeResultsIdentifier" },
								e.action,
								{ e.section, "TelescopeResultsComment" },
							})
						end,
						filename = file,
						lnum = e.lnum,
					}
				end,
			}),
			sorter = conf.generic_sorter({}),
			previewer = conf.grep_previewer({}),
			attach_mappings = function(prompt_bufnr)
				actions.select_default:replace(function()
					local entry = action_state.get_selected_entry()
					actions.close(prompt_bufnr)
					if entry then
						M.open(entry.lnum)
					end
				end)
				return true
			end,
		})
		:find()
end

return M
