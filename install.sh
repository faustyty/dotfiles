#!/bin/bash
# ============================================
# Dotfiles Installation Script
# ============================================

DOTFILES_DIR="$HOME/Coding_Env/dotfiles"

echo "🚀 Installing dotfiles from $DOTFILES_DIR..."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "📦 Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    
    # Add Homebrew to PATH for Apple Silicon Macs
    if [[ $(uname -m) == 'arm64' ]]; then
        echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> ~/.zprofile
        eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
fi

# Install CLI tools
echo "📦 Installing CLI tools..."
brew install neovim tmux fzf ripgrep git starship node

# Install GUI apps
echo "📦 Installing GUI applications..."
brew install --cask iterm2
brew install --cask nikitabobko/tap/aerospace

# Install Claude Code
echo "🤖 Installing Claude Code..."
npm install -g @anthropic-ai/claude-code

# Install vim-plug
echo "🔌 Installing vim-plug..."
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
       https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'

# Create necessary directories
mkdir -p ~/.config/nvim
mkdir -p ~/.config/aerospace

# Backup existing configs
echo "💾 Backing up existing configs..."
[ -f ~/.config/nvim/init.vim ] && mv ~/.config/nvim/init.vim ~/.config/nvim/init.vim.backup
[ -f ~/.zshrc ] && mv ~/.zshrc ~/.zshrc.backup
[ -f ~/.tmux.conf ] && mv ~/.tmux.conf ~/.tmux.conf.backup
[ -f ~/.config/starship.toml ] && mv ~/.config/starship.toml ~/.config/starship.toml.backup
[ -f ~/.config/aerospace/aerospace.toml ] && mv ~/.config/aerospace/aerospace.toml ~/.config/aerospace/aerospace.toml.backup

# Create symlinks
echo "🔗 Creating symlinks..."
ln -sf "$DOTFILES_DIR/init.vim" ~/.config/nvim/init.vim
ln -sf "$DOTFILES_DIR/.zshrc" ~/.zshrc
ln -sf "$DOTFILES_DIR/.tmux.conf" ~/.tmux.conf
ln -sf "$DOTFILES_DIR/starship.toml" ~/.config/starship.toml
ln -sf "$DOTFILES_DIR/aerospace.toml" ~/.config/aerospace/aerospace.toml

echo ""
echo "✅ Installation complete!"
echo ""
echo "📋 Next steps:"
echo "1. Restart your terminal (or open iTerm2)"
echo "2. Run 'nvim' and execute :PlugInstall"
echo "3. Get Claude API key from: https://console.anthropic.com/settings/keys"
echo "4. Add to ~/.zshrc: export ANTHROPIC_API_KEY='your-key'"
echo "5. Log out and log back in for AeroSpace to start"
echo ""
echo "🎉 Enjoy your minimal setup!"
