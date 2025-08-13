return {
	{ "nvim-telescope/telescope-ui-select.nvim" },
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.5",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local telescope = require("telescope")
			local actions = require("telescope.actions") -- Импортируем действия
			local builtin = require("telescope.builtin")

			telescope.setup({
				defaults = {
					-- initial_mode = "normal",
					mappings = {
						n = {
							["d"] = actions.delete_buffer, -- Закрытие буфера в нормальном режиме (normal)
						},
					},
				},
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
				},
			})

			-- Хоткеи для поиска
			vim.keymap.set("n", "<leader>f", builtin.find_files, { desc = "[F]ind [F]ile" })
			vim.keymap.set("n", "<leader>g", builtin.live_grep, { desc = "[F]ind [G]rep" })
			vim.keymap.set("n", "<leader>b", builtin.buffers, { desc = "[F]ind [B]uffer" })
			vim.keymap.set("n", "<leader>r", builtin.oldfiles, { desc = "[F]ind [R]ecent" })
			vim.keymap.set("n", "<leader>z", builtin.highlights, { desc = "[F]ind [M]arks" })
			local actions = require("telescope.actions")
			local pickers = require("telescope.pickers")
			local finders = require("telescope.finders")
			local conf = require("telescope.config").values
			local pickers = require("telescope.pickers")
			local finders = require("telescope.finders")
			local conf = require("telescope.config").values

			local function shorten_path(path)
				-- Сокращаем путь до максимум 3 уровней вложенности
				local parts = {}
				for part in path:gmatch("[^/]+") do
					table.insert(parts, part)
				end

				-- Оставляем последние 3 части (или меньше, если путь короткий)
				local shortened = {}
				for i = math.max(1, #parts - 2), #parts do
					table.insert(shortened, parts[i])
				end

				-- Если путь начинается с ~/, сохраняем это
				if path:sub(1, 2) == "~/" then
					return "~/" .. table.concat(shortened, "/")
				else
					return (path:match("^/") and "/" or "") .. table.concat(shortened, "/")
				end
			end
			local pickers = require("telescope.pickers")
			local finders = require("telescope.finders")
			local conf = require("telescope.config").values
			local hl = require("telescope.utils").highlighter -- Для подсветки

			local function shorten_path(path)
				-- Сокращаем путь до 3 уровней вложенности
				local parts = {}
				for part in path:gmatch("[^/]+") do
					table.insert(parts, part)
				end
				local shortened = {}
				for i = math.max(1, #parts - 2), #parts do
					table.insert(shortened, parts[i])
				end
				if path:sub(1, 2) == "~/" then
					return "~/" .. table.concat(shortened, "/")
				else
					return (path:match("^/") and "/" or "") .. table.concat(shortened, "/")
				end
			end
			local pickers = require("telescope.pickers")
			local finders = require("telescope.finders")
			local conf = require("telescope.config").values

			local function shorten_path(path)
				-- Сокращаем путь до максимум 3 уровней вложенности
				local parts = {}
				for part in path:gmatch("[^/]+") do
					table.insert(parts, part)
				end

				-- Оставляем последние 3 части (или меньше, если путь короткий)
				local shortened = {}
				for i = math.max(1, #parts - 2), #parts do
					table.insert(shortened, parts[i])
				end

				-- Если путь начинается с ~/, сохраняем это
				if path:sub(1, 2) == "~/" then
					return "~/" .. table.concat(shortened, "/")
				else
					return (path:match("^/") and "/" or "") .. table.concat(shortened, "/")
				end
			end

			local function my_marks(opts)
				opts = opts or {}
				pickers
					.new(opts, {
						prompt_title = "Global Marks",
						finder = finders.new_table({
							results = vim.fn.getmarklist(),
							entry_maker = function(entry)
								-- Фильтруем только глобальные метки (a-z, A-Z)
								if not entry.mark:match("^'[A-Z]$") then
									return nil
								end

								-- Сокращаем путь к файлу
								local file_short = shorten_path(entry.file)

								return {
									value = entry.mark,
									display = string.format("%s → %s", entry.mark, file_short),
									ordinal = entry.mark,
									filename = entry.file,
									lnum = entry.pos[2],
								}
							end,
						}),
						sorter = conf.generic_sorter(opts),
						previewer = conf.grep_previewer(opts),
					})
					:find()
			end

			-- Вызов кастомной команды
			vim.keymap.set("n", "<leader>m", my_marks, { desc = "Find Global Marks" })
			telescope.load_extension("ui-select")
		end,
	},
}
