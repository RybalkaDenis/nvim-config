#!/usr/bin/env bash

set -e

echo "🚀 Installing Neovim/Vim Configuration..."

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Install Neovim on Linux if missing
if ! command -v nvim &> /dev/null && [ "$(uname -s)" = "Linux" ]; then
    echo -e "${YELLOW}📥 Installing Neovim...${NC}"
    curl -fLo /tmp/nvim.tar.gz \
        https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
    sudo tar -xzf /tmp/nvim.tar.gz -C /opt/
    sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
    rm -f /tmp/nvim.tar.gz
    echo -e "${GREEN}✓ Neovim installed${NC}"
fi

# Backup existing configs
echo -e "${YELLOW}📦 Backing up existing configs...${NC}"
if [ -f ~/.vimrc ]; then
    mv ~/.vimrc ~/.vimrc.backup
    echo "   ✓ Backed up ~/.vimrc to ~/.vimrc.backup"
fi

if [ -f ~/.config/nvim/init.vim ]; then
    mv ~/.config/nvim/init.vim ~/.config/nvim/init.vim.backup
    echo "   ✓ Backed up ~/.config/nvim/init.vim to ~/.config/nvim/init.vim.backup"
fi

# Create nvim config directory
mkdir -p ~/.config/nvim

# Download configs
echo -e "${YELLOW}⬇️  Downloading configuration files...${NC}"
curl -fsSL https://raw.githubusercontent.com/RybalkaDenis/nvim-config/master/.vimrc -o ~/.vimrc
curl -fsSL https://raw.githubusercontent.com/RybalkaDenis/nvim-config/master/init.vim -o ~/.config/nvim/init.vim

echo -e "${GREEN}✓ Config files installed!${NC}"

# Check for vim-plug
if [ ! -f ~/.vim/autoload/plug.vim ]; then
    echo -e "${YELLOW}📥 Installing vim-plug for Vim...${NC}"
    curl -fLo ~/.vim/autoload/plug.vim --create-dirs \
        https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
    echo -e "${GREEN}✓ vim-plug installed for Vim${NC}"
fi

if [ ! -f "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim ]; then
    echo -e "${YELLOW}📥 Installing vim-plug for Neovim...${NC}"
    sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
           https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
    echo -e "${GREEN}✓ vim-plug installed for Neovim${NC}"
fi

# Check for Node.js
if ! command -v node &> /dev/null; then
    echo -e "${RED}⚠️  Node.js not found. CoC.nvim requires Node.js 14+${NC}"
    echo "   Install: https://nodejs.org/"
else
    NODE_VERSION=$(node --version)
    echo -e "${GREEN}✓ Node.js ${NODE_VERSION} detected${NC}"
fi

echo ""
echo -e "${GREEN}🎉 Installation complete!${NC}"
echo ""
echo "Next steps:"
echo "  1. Open vim/nvim and run:  :PlugInstall"
echo "  2. Install CoC extensions: :CocInstall coc-tsserver coc-json coc-eslint"
echo ""
echo "Or run automatically:"
echo "  vim +PlugInstall +qall"
echo "  vim -c 'CocInstall -sync coc-tsserver coc-json coc-eslint|q'"
echo ""
echo "For more info, see: https://github.com/RybalkaDenis/nvim-config"
