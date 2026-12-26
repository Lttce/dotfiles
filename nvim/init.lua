-- style

vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.list = true

-- edit

vim.cmd('set tabstop=4 shiftwidth=4 shiftround expandtab')
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.mouse = ''
vim.opt.clipboard = 'unnamedplus'

vim.keymap.set('i', 'jk', '<esc>')
vim.keymap.set({ 'n', 'x' }, 'x', '"_x')
vim.keymap.set('t', '<esc>', '<C-\\><C-n>')

-- 組み込みプラグインを無効化
-- vim.g.loaded_netrw = 1
-- vim.g.loaded_netrwPlugin = 1
vim.g.loaded_gzip = 1
vim.g.loaded_zip = 1
vim.g.loaded_zipPlugin = 1
vim.g.loaded_tar = 1
vim.g.loaded_tarPlugin = 1
vim.g.loaded_getscript = 1
vim.g.loaded_getscriptPlugin = 1
vim.g.loaded_vimball = 1
vim.g.loaded_vimballPlugin = 1
vim.g.loaded_2html_plugin = 1
vim.g.loaded_logipat = 1
vim.g.loaded_rrhelper = 1
vim.g.loaded_spellfile_plugin = 1
vim.g.loaded_matchit = 1
vim.g.loaded_tutor_mode_plugin = 1

-- provider を無効化
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0

