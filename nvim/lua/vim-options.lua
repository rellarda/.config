vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=4")
vim.cmd("set shiftwidth=4")
vim.cmd("set relativenumber")
vim.g.mapleader = " "
vim.g.background = "light"

vim.g.netrw_banner = 0 -- Убрать верхний баннер (1 = показывать)
vim.g.netrw_winsize = 50 -- Размер окна (в % от ширины экрана)
vim.g.netrw_preview = 1 -- Превью справа (1=вертикально, 2=горизонтально)
vim.g.netrw_alto = 0 -- Превью снизу (если `preview=2`, 0=нет, 1=да)
vim.g.netrw_cursor = 0  -- отключает подсветку строки

-- vim.o.winborder = "rounded"
vim.o.signcolumn = "yes"

vim.opt.swapfile = false

-- Navigate vim panes better
vim.keymap.set("n", "<Space>k", ":wincmd k<CR>")
vim.keymap.set("n", "<Space>j", ":wincmd j<CR>")
vim.keymap.set("n", "<Space>h", ":wincmd h<CR>")
vim.keymap.set("n", "<Space>l", ":wincmd l<CR>")

vim.keymap.set("n", "<Space>,", ":nohlsearch<CR>")
vim.wo.number = true

vim.cmd("set noshowmode")
vim.cmd("set laststatus=0")
vim.cmd("set noruler")
vim.cmd("set linebreak")
vim.cmd("set wildmenu")
vim.cmd("set noshowcmd")
vim.cmd("set ttyfast")
vim.cmd("set notermguicolors")
vim.cmd("set scrolloff=0")
vim.opt.fillchars = { eob = " " } -- заменяет `~` на пробел
vim.opt.winbar = "%=%m %t"

vim.cmd("colorscheme retrobox")

vim.cmd([[
" Убираем фон у Neovim
highlight Normal guibg=NONE ctermbg=NONE
highlight NonText guibg=NONE ctermbg=NONE
highlight NormalNC guibg=NONE ctermbg=NONE
highlight LineNr guibg=NONE ctermbg=NONE
highlight SignColumn guibg=NONE ctermbg=NONE
highlight EndOfBuffer guibg=NONE ctermbg=NONE
highlight CursorLineNr guibg=NONE ctermbg=NONE 
highlight CursorLineFold guibg=NONE ctermbg=NONE 
]])

vim.cmd([[
" Прозрачные всплывающие окна
highlight FloatBorder guibg=NONE ctermbg=NONE
highlight NormalFloat guibg=NONE ctermbg=NONE
highlight Pmenu guibg=NONE ctermbg=NONE
highlight PmenuSel guibg=NONE ctermbg=NONE
highlight PmenuSbar guibg=NONE ctermbg=NONE
highlight PmenuThumb guibg=NONE ctermbg=NONE
]])
