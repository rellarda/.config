return {
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp", -- Источник для LSP
			"hrsh7th/cmp-buffer", -- Источник для автодополнения по текущему буферу
			"hrsh7th/cmp-path", -- Источник для автодополнения путей
		},
		config = function()
			local cmp = require("cmp")

			cmp.setup({
				-- Отключаем все, что связано с сниппетами
				snippet = {
					expand = function(args) end, -- Просто оставляем пустую функцию, если не используем сниппеты
				},

				-- Настройка маппинга для автодополнения
				mapping = cmp.mapping.preset.insert({
					["j"] = cmp.mapping.select_next_item(), -- Перемещение к следующему элементу
					["k"] = cmp.mapping.select_prev_item(), -- Перемещение к предыдущему элементу
					["<CR>"] = cmp.mapping.confirm({ select = true }), -- Подтверждение выбора
					["<C-Space>"] = cmp.mapping.complete(), -- Открытие окна автодополнения вручную
				}),

				-- Источники для автодополнения
				sources = {
					{ name = "nvim_lsp" }, -- Источник для LSP
					{ name = "buffer" }, -- Источник для автодополнения из текущего буфера
					{ name = "path" }, -- Источник для автодополнения путей файлов
				},

				-- Настройки окна автодополнения (визуальные настройки)
				window = {
					completion = {
						border = "rounded",
						winhighlight = "Normal:Normal,CursorLine:Visual,Search:None", -- Цвета для окон
						col_offset = 0, -- Смещение для вывода
						side_padding = 1, -- Отступы
						winblend = 0, -- Прозрачность окна (от 0 до 100, чем больше, тем более прозрачное)
						scrollbar = false,
					},
					documentation = {
						border = "rounded",
						winhighlight = "Normal:Normal,CursorLine:Visual,Search:None", -- Цвета для окна документации
						scrollbar = false,
						winblend = 0, -- Прозрачность окна документации (от 0 до 100)
					},
				},

				-- Визуальные настройки
				completion = {
					completeopt = "menu,menuone,noselect", -- Устанавливаем опции для всплывающего окна автодополнения
					autocomplete = false, -- Отключаем автоматическое появление окна
					auto_select = true, -- Отключаем автоматический выбор
				},
			})
		end,
	},
}
