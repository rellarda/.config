return {
	{
		"stevearc/oil.nvim",
		---@module 'oil'
		---@type oil.SetupOpts
		opts = {},
		-- Optional dependencies
		dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
		-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
		lazy = false,
	},

	{
		"windwp/nvim-autopairs",
		config = {
			event = "InsertEnter",
			config = true,
		},
	},

	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		config = function()
			require("plugins.telescope")
		end,
	},

	{
		"nvimtools/none-ls.nvim",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			require("plugins/none-ls")
		end,
	},

	{
		"chentoast/marks.nvim",
		event = "VeryLazy",
		opts = {},
		config = function()
			require("marks").setup({
				default_mappings = true,
			})
		end,
	},

	{

		"m4xshen/hardtime.nvim",
		dependencies = { "MunifTanjim/nui.nvim" },
		opts = {
			max_time = 100000,
			max_count = 1,
			hint = false,
			notification = false,
		},
	},

	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		-- Configuration loaded from lua/plugins/treesitter.lua
		config = function()
			require("plugins.treesitter")
		end,
	},
	{
		"folke/flash.nvim",
		event = "VeryLazy",
		---@type Flash.Config
		opts = {},
        -- stylua: ignore
        keys = {
            { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
            --{ "S",     mode = { "n", "x", "o" }, function() require("flash").treesitter() end,        desc = "Flash Treesitter" },
            --{ "r",     mode = "o",               function() require("flash").remote() end,            desc = "Remote Flash" },
            --{ "R",     mode = { "o", "x" },      function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
            --{ "<c-s>", mode = { "c" },           function() require("flash").toggle() end,            desc = "Toggle Flash Search" },
        },
	},

	{
		"williamboman/mason.nvim",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
			"neovim/nvim-lspconfig",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			require("mason").setup()
			require("mason-lspconfig").setup({
				ensure_installed = { "lua_ls", "pyright" },
				automatic_installation = true,
			})

			local lspconfig = require("lspconfig")
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			local on_attach = function(_, bufnr)
				local map = vim.keymap.set
				local opts = { buffer = bufnr, silent = true }
				map("n", "gd", vim.lsp.buf.definition, opts)
				--map("n", "<leader>rn", vim.lsp.buf.rename, opts)
			end

			local on_setup = function(server_name)
				lspconfig[server_name].setup({
					on_attach = on_attach,
					capabilities = capabilities,
				})
			end

			require("mason-lspconfig").setup_handlers({
				function(server_name)
					on_setup(server_name)
				end,
			})
			--			vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, {
			--				border = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" },
			--				max_width = 80,
			--				max_height = 20,
			--			})
			--
			-- Diagnostics toggle
			local diagnostics_enabled = false
			vim.diagnostic.enable(false)
			function _G.toggle_diagnostics()
				diagnostics_enabled = not diagnostics_enabled
				if diagnostics_enabled then
					vim.diagnostic.enable()
					print("Diagnostics enabled")
				else
					vim.diagnostic.enable(false)
					print("Diagnostics disabled")
				end
			end

			lspconfig.pyright.setup({
				on_attach = on_attach,
				capabilities = capabilities,
				settings = {
					python = {
						analysis = {
							django = true,
						},
					},
				},
			})
			vim.keymap.set("n", "<C-l>", toggle_diagnostics, { noremap = true, silent = true })
		end,
	},
}
