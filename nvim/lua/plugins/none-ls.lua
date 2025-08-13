return {
	"nvimtools/none-ls.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				-- Форматтер для Python (PEP8)
				null_ls.builtins.formatting.black,
				null_ls.builtins.formatting.stylua,
				null_ls.builtins.formatting.biome,

				null_ls.builtins.formatting.xmllint,

				-- Форматтер для Django templates
				null_ls.builtins.formatting.djlint.with({
					extra_args = { "--profile", "django" },
				}),

				-- Диагностика для Django templates (опционально)
				null_ls.builtins.diagnostics.djlint.with({
					extra_args = { "--profile", "django" },
				}),
			},
			on_attach = function(client, bufnr)
				if client.supports_method("textDocument/formatting") then
					vim.keymap.set("n", "<C-f>", function()
						vim.lsp.buf.format({ bufnr = bufnr })
					end, { noremap = true, silent = true, buffer = bufnr })
				end
			end,
		})
	end,
}
