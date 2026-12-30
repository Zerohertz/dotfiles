# -------- Brew -------- #
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# -------- Term -------- #
brew install --cask kitty
brew install --cask ghostty

# -------- Git -------- #
brew install git
brew install gnupg
brew install bat
brew install delta

# -------- Karabiner -------- #
brew install --cask karabiner-elements

# -------- AeroSpace -------- #
brew install --cask nikitabobko/tap/aerospace
defaults write com.apple.dock expose-group-apps -bool true
defaults write -g NSAutomaticWindowAnimationsEnabled -bool false
defaults write -g NSWindowShouldDragOnGesture -bool true
killall Dock

# -------- Dev -------- #
brew install gh

brew install cmake
brew install llvm
brew install rust
brew install rustup
brew install rust-analyzer
brew install go
brew install openjdk@17
brew install openjdk@21

brew install uv
# brew install --cask miniconda
brew install nvm
brew install bun
curl -s "https://get.sdkman.io" | bash

brew install terraform
brew install --cask docker
brew install kubernetes-cli
brew install kubecolor

brew install just

brew install mysql-client
brew install mongodb-community-shell

brew install --cask postman
brew install --cask mactex

# npm install -g @anthropic-ai/claude-code
# npm install -g ccusage
# npm install -g oh-my-claude-sisyphus@latest
# npm install -g opencode-ai@latest
# npx oh-my-opencode install
# npm install -g @google/gemini-cli
brew install --cask google-gemini
brew install --cask antigravity

# -------- Neovim -------- #
bash <(curl -fsSL https://raw.githubusercontent.com/Zerohertz/nvim/refs/heads/main/scripts/install.sh)
brew install --cask neovide
brew install --cask font-jetbrains-mono-nerd-font
brew install --cask font-sarasa-gothic
brew install --cask font-meslo-for-powerlevel10k
brew install wget
brew install fd
brew install ripgrep
brew install lazygit
brew install luarocks
brew install fish
brew install imagemagick
brew install gs
brew install mmdbctl
pip install neovim isort black pylatexenc
npm install -g neovim tree-sitter-cli

# -------- VSCode -------- #
brew install --cask visual-studio-code

# -------- CLI -------- #
brew install eza
brew install tmux
brew install speedtest-cli
brew install autojump
brew install neofetch
brew install btop

# -------- Util -------- #
brew install --cask betterdisplay
brew install --cask openvpn-connect
brew install --cask twingate
brew install --cask nextcloud
brew install --cask google-drive
brew install --cask slack
brew install --cask discord

# defaults write -g ApplePressAndHoldEnabled -bool false
