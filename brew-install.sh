#!/bin/zsh

# Terminal
brew install --cask ghostty
brew install starship
brew install tmux

# Neovim build dependencies
brew install ninja cmake gettext curl
# nvim-treesitter (main branch) compiles parsers with it; must not come from npm
brew install tree-sitter-cli

# Search and navigation
brew install fzf
brew install fd
brew install ripgrep
brew install tree

# Git
brew install gh
brew install git-delta
brew install lazygit
brew install gnupg

# Development
brew install pyenv
brew install stylua
brew install jq
brew install bat
brew install wget
brew install htop

# Fonts
brew install --cask font-jetbrains-mono-nerd-font
brew install --cask font-victor-mono-nerd-font
brew install --cask font-meslo-lg-nerd-font
