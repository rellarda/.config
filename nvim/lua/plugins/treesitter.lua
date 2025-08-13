return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    dependencies = { -- Добавляем текстовые объекты как зависимость
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    config = function()
      local config = require("nvim-treesitter.configs")
      config.setup({
        autotag = { enable = true },
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
        -- Добавляем секцию textobjects
        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = "@function.outer",
              ["if"] = "@function.inner",
              ["ac"] = "@class.outer",
              ["ic"] = "@class.inner",
              ["aa"] = "@parameter.outer",
              ["ia"] = "@parameter.inner",
              ["at"] = "@tag.outer",
              ["it"] = "@tag.inner",
              ["ai"] = "@conditional.inner",
              ["aI"] = "@conditional.outer",
              ["gc"] = "@comment.outer",
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              ["]f"] = "@function.outer",
              ["]c"] = "@class.outer",
              ["]t"] = "@tag.inner",
            },
            goto_previous_start = {
              ["[f"] = "@function.outer",
              ["[c"] = "@class.outer",
              ["[t"] = "@tag.inner",
            },
          },
        },
      })
    end,
  },
}
