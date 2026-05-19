# Neovim/Vim Configuration

Complete Neovim and Vim configuration optimized for **React, TypeScript, and JavaScript development**.

## Features

### 🚀 Core Features
- **LSP Autocomplete** - CoC.nvim with IntelliSense
- **Async Linting** - ALE with ESLint integration
- **Code Formatting** - Prettier with auto-formatting
- **File Navigation** - NERDTree sidebar + CtrlP fuzzy finder
- **Snippets** - UltiSnips with React/ES6 snippets
- **Syntax Highlighting** - JS, TS, JSX, TSX, Terraform, Docker, Solidity

### 📋 Key Plugins
- `coc.nvim` - LSP client (autocomplete, go-to-definition, diagnostics)
- `ale` - Async linting with ESLint
- `vim-prettier` - Prettier formatter
- `nerdtree` - File explorer
- `ctrlp.vim` - Fuzzy file finder
- `vim-surround` - Edit surrounding quotes/brackets
- `vim-airline` - Status bar
- `ultisnips` - Snippet engine

### ⌨️ Key Bindings
- `Ctrl+n` - Toggle NERDTree file explorer
- `gf` - Open file under cursor in new split
- `Ctrl+w + arrows` - Navigate between windows (in neovim terminal mode)
- `Enter` - Accept autocomplete suggestion (CoC)
- Full list of vim-surround and other plugin keybindings available

## Quick Install

### One-liner (Mac/Linux)

```bash
curl -fsSL https://raw.githubusercontent.com/RybalkaDenis/nvim-config/master/install.sh | bash
```

Or manually:

```bash
# Backup existing configs
mv ~/.vimrc ~/.vimrc.backup 2>/dev/null
mv ~/.config/nvim/init.vim ~/.config/nvim/init.vim.backup 2>/dev/null

# Create nvim config directory
mkdir -p ~/.config/nvim

# Download configs
curl -fsSL https://raw.githubusercontent.com/RybalkaDenis/nvim-config/master/.vimrc -o ~/.vimrc
curl -fsSL https://raw.githubusercontent.com/RybalkaDenis/nvim-config/master/init.vim -o ~/.config/nvim/init.vim

echo "✓ Config files installed!"
```

### Install Plugin Manager (vim-plug)

```bash
# For Vim
curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
    https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

# For Neovim
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
```

### Install Plugins

```bash
# Open vim/nvim and run:
:PlugInstall

# Or from command line:
vim +PlugInstall +qall
# or
nvim +PlugInstall +qall
```

### Install CoC Extensions

CoC needs Node.js language servers:

```bash
# Open vim/nvim and run:
:CocInstall coc-tsserver coc-json coc-css coc-html coc-eslint

# Or from command line:
vim -c 'CocInstall -sync coc-tsserver coc-json coc-css coc-html coc-eslint|q'
```

## Requirements

### Mandatory
- **Vim 8.0+** or **Neovim 0.5+**
- **Node.js 14+** (for CoC.nvim)
- **Git**

### Optional but Recommended
- `ripgrep` - Faster grep
- `eslint` - JavaScript linting
- `prettier` - Code formatting
- `yarn` or `npm` - For vim-prettier installation

### Install Dependencies (Mac)

```bash
# Using Homebrew
brew install neovim node git ripgrep

# Install eslint and prettier globally (optional)
npm install -g eslint prettier
```

### Install Dependencies (Linux)

```bash
# Ubuntu/Debian
sudo apt update
sudo apt install neovim nodejs npm git ripgrep

# Fedora
sudo dnf install neovim nodejs npm git ripgrep

# Install eslint and prettier globally (optional)
npm install -g eslint prettier
```

## Configuration Overview

### Structure
```
~/.vimrc                    # Main config with all plugins and settings
~/.config/nvim/init.vim     # Neovim wrapper (sources .vimrc + adds nvim features)
```

### Editor Settings
- **Indentation**: 2 spaces (standard for JS/React)
- **Line numbers**: Enabled with relative numbers
- **Clipboard**: System clipboard integration
- **Search**: Smart case-insensitive
- **Theme**: Tomorrow-Night-Eighties (dark)

### Linting Configuration
ALE is configured for optimal performance:
- Lints on leaving insert mode (not while typing)
- 500ms delay before linting
- ESLint for JS/TS/JSX/TSX files
- Error/warning signs: ❌ ⚠️

### Prettier Configuration
- Tab width: 2 spaces
- Single quotes
- Trailing commas
- Bracket spacing

## Usage

### File Navigation
```bash
# NERDTree (file explorer)
Ctrl+n          # Toggle NERDTree

# CtrlP (fuzzy finder)
Ctrl+p          # Open CtrlP
Type to search, Enter to open

# Go to file
gf              # Open file under cursor in split
```

### Editing
```bash
# Surround (change quotes/brackets)
cs"'            # Change "hello" to 'hello'
ds"             # Delete surrounding "
ysiw"           # Surround word with "

# Snippets (UltiSnips)
Ctrl+Enter      # Expand snippet
```

### LSP (CoC.nvim)
```bash
gd              # Go to definition
gy              # Go to type definition
gr              # Find references
K               # Show documentation
Enter           # Accept autocomplete
```

### Window Management
```bash
:split          # Horizontal split
:vsplit         # Vertical split
Ctrl+w + hjkl   # Navigate windows
Ctrl+w + arrows # Navigate windows (neovim terminal)
```

## Customization

### Add Your Own Settings

Edit `~/.vimrc` to add your custom configuration:

```vim
" Your custom settings go here
set relativenumber
let g:prettier#autoformat = 1
```

### Add More Plugins

Edit `~/.vimrc` and add plugins in the vim-plug section:

```vim
call plug#begin('~/.vim/plugged')
" ... existing plugins ...
Plug 'your-new/plugin'
call plug#end()
```

Then run `:PlugInstall`

## Troubleshooting

### CoC not working?
```bash
# Check Node.js version (needs 14+)
node --version

# Reinstall CoC
:CocUninstall coc-tsserver
:CocInstall coc-tsserver

# Check CoC status
:CocInfo
```

### Prettier not formatting?
```bash
# Install Prettier in your project
npm install --save-dev prettier

# Or globally
npm install -g prettier
```

### ESLint errors?
```bash
# Install ESLint in your project
npm install --save-dev eslint

# Or globally
npm install -g eslint
```

### Slow performance?
```bash
# Disable unused plugins by commenting them out in .vimrc
" Plug 'plugin-you-dont-use'

# Then run
:PlugClean
```

## Uninstall

```bash
# Remove configs
rm ~/.vimrc
rm -rf ~/.config/nvim

# Restore backups
mv ~/.vimrc.backup ~/.vimrc
mv ~/.config/nvim/init.vim.backup ~/.config/nvim/init.vim

# Remove plugins
rm -rf ~/.vim/plugged
rm -rf ~/.local/share/nvim/plugged
```

## Works Great With

- [tmux-config](https://github.com/RybalkaDenis/tmux-config) - Vim-style tmux configuration
- React Native projects
- TypeScript projects
- Node.js development

## License

MIT
