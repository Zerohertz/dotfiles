SHELL := /bin/zsh
USER := $(shell whoami)
ROOT_HOME := $(shell echo ~root)

.PHONY: linux
linux: zsh p10k git gpg agent tmux vim nvim neofetch

.PHONY: macos
macos: zsh p10k git gpg agent tmux vim nvim neofetch kitty ghostty aerospace neovide kix

.PHONY: zsh
zsh:
	@ln -sf $(CURDIR)/.zshenv $(HOME)/.zshenv
	@ln -sf $(CURDIR)/.zprofile $(HOME)/.zprofile
	@ln -sf $(CURDIR)/.zshrc $(HOME)/.zshrc
ifneq ($(USER), root)
	@sudo ln -sf $(CURDIR)/.zshenv $(ROOT_HOME)/.zshenv
	@sudo ln -sf $(CURDIR)/.zprofile $(ROOT_HOME)/.zprofile
	@sudo ln -sf $(CURDIR)/.zshrc $(ROOT_HOME)/.zshrc
	@sudo rm -rf $(ROOT_HOME)/.oh-my-zsh
	@sudo cp -r $(HOME)/.oh-my-zsh $(ROOT_HOME)/.oh-my-zsh
	@sudo mkdir -p $(ROOT_HOME)/.cache && sudo cp -r $(HOME)/.cache/gitstatus $(ROOT_HOME)/.cache/gitstatus
endif

.PHONY: p10k
p10k:
	@ln -sf $(CURDIR)/.p10k.zsh $(HOME)/.p10k.zsh
ifneq ($(USER), root)
	@sudo ln -sf $(CURDIR)/.p10k.zsh $(ROOT_HOME)/.p10k.zsh
endif

.PHONY: git
git:
	@ln -sf $(CURDIR)/.gitconfig $(HOME)/.gitconfig

.PHONY: gpg
gpg:
	@mkdir -p $(HOME)/.gnupg
	@ln -sf $(CURDIR)/.gnupg/gpg-agent.conf $(HOME)/.gnupg/gpg-agent.conf

.PHONY: agent
agent:
	@mkdir -p $(HOME)/.gemini $(HOME)/.gemini/config
	@ln -sf $(CURDIR)/agent/GEMINI.md $(HOME)/.gemini/GEMINI.md
	@ln -sf $(HOME)/.gemini/GEMINI.md $(HOME)/.gemini/config/GEMINI.md
	@cd $(CURDIR)/agent && git switch main && git pull origin main

.PHONY: tmux
tmux:
	@ln -sf $(CURDIR)/.tmux.conf $(HOME)/.tmux.conf

.PHONY: vim
vim:
	@ln -sf $(CURDIR)/.vimrc $(HOME)/.vimrc
ifneq ($(USER), root)
	@sudo ln -sf $(CURDIR)/.vimrc $(ROOT_HOME)/.vimrc
endif

.PHONY: nvim
nvim:
	@mkdir -p $(HOME)/.config && rm -rf $(HOME)/.config/nvim
	@ln -sf $(CURDIR)/.config/nvim $(HOME)/.config/nvim
ifneq ($(USER), root)
	@sudo mkdir -p $(ROOT_HOME)/.config && sudo rm -rf $(ROOT_HOME)/.config/nvim
	@sudo ln -sf $(CURDIR)/.config/nvim $(ROOT_HOME)/.config/nvim
	@mkdir -p $(HOME)/.cache/nvim $(HOME)/.local/share/nvim
	@sudo mkdir -p $(ROOT_HOME)/.cache && sudo ln -sf $(HOME)/.cache/nvim $(ROOT_HOME)/.cache
	@sudo mkdir -p $(ROOT_HOME)/.local/share && sudo ln -sf $(HOME)/.local/share/nvim $(ROOT_HOME)/.local/share
endif
	@cd $(CURDIR)/.config/nvim && git switch main && git pull origin main

.PHONY: neofetch
neofetch:
	@rm -rf $(HOME)/.config/neofetch
	@ln -sf $(CURDIR)/.config/neofetch $(HOME)/.config/neofetch

.PHONY: kitty
kitty:
	@rm -rf $(HOME)/.config/kitty
	@ln -sf $(CURDIR)/.config/kitty $(HOME)/.config/kitty

.PHONY: ghostty
ghostty:
	@rm -rf $(HOME)/.config/ghostty
	@ln -sf $(CURDIR)/.config/ghostty $(HOME)/.config/ghostty

.PHONY: aerospace
aerospace:
	@rm -rf $(HOME)/.config/aerospace
	@ln -sf $(CURDIR)/.config/aerospace $(HOME)/.config/aerospace

.PHONY: neovide
neovide:
	@rm -rf $(HOME)/.config/neovide
	@ln -sf $(CURDIR)/.config/neovide $(HOME)/.config/neovide

.PHONY: kix
kix:
	@curl -L https://github.com/Zerohertz/kix/releases/latest/download/kix-darwin-arm64.tar.gz | tar -xz
	@sudo mv kix /usr/local/bin/
