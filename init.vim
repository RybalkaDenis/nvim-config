" Source the main vimrc
source ~/.vimrc

" Additional Neovim-specific configuration
if has('nvim')
  lua << EOF
  -- Enable mouse for window switching
  vim.opt.mouse = 'a'
  vim.opt.mousefocus = true

  -- Use system clipboard (makes y and p use system clipboard)
  vim.opt.clipboard = 'unnamedplus'

  -- Enable line numbers
  vim.opt.number = true
  vim.opt.relativenumber = true

  -- Better search
  vim.opt.ignorecase = true
  vim.opt.smartcase = true

  -- Terminal mode keymaps for window navigation
  vim.keymap.set('t', '<C-w><Left>', '<C-\\><C-n><C-w>h', { desc = 'Move to left window from terminal' })
  vim.keymap.set('t', '<C-w><Right>', '<C-\\><C-n><C-w>l', { desc = 'Move to right window from terminal' })
  vim.keymap.set('t', '<C-w><Up>', '<C-\\><C-n><C-w>k', { desc = 'Move to upper window from terminal' })
  vim.keymap.set('t', '<C-w><Down>', '<C-\\><C-n><C-w>j', { desc = 'Move to lower window from terminal' })
  vim.keymap.set('t', '<C-w>w', '<C-\\><C-n><C-w>w', { desc = 'Cycle windows from terminal' })
EOF
endif