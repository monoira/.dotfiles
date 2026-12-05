#!/usr/bin/env bash

sudo -v

echo "<--- Starting installation... --->"
git clone --recurse-submodules git@github.com:monoira/.dotfiles.git ~/.dotfiles

# dependencies
sudo dnf upgrade -y --refresh && flatpak update -y
sudo dnf install -y stow git

# change gnome settings via gsettings
bash ~/.dotfiles/install_scripts/set_gsettings.sh

# simple automated installations
bash ~/.dotfiles/install_scripts/packages.sh
bash ~/.dotfiles/install_scripts/packages_copr.sh
bash ~/.dotfiles/install_scripts/packages_flatpak.sh

# complicated automated installations
bash ~/.dotfiles/install_scripts/install_nerd_font.sh
bash ~/.dotfiles/install_scripts/install_docker.sh
bash ~/.dotfiles/install_scripts/install_virtualbox.sh
bash ~/.dotfiles/install_scripts/install_nvm.sh
bash ~/.dotfiles/install_scripts/install_opencode.sh
bash ~/.dotfiles/install_scripts/install_cmus.sh
bash ~/.dotfiles/install_scripts/install_vimv.sh
bash ~/.dotfiles/install_scripts/install_vscode.sh
bash ~/.dotfiles/install_scripts/install_github_aws_and_pulumi.sh
bash ~/.dotfiles/install_scripts/install_obsidian_and_syncthing.sh
bash ~/.dotfiles/install_scripts/install_global_node_packages.sh

# flatpak packages and games
bash ~/.dotfiles/install_scripts/install_games.sh

# clone git repositories
bash ~/.dotfiles/install_scripts/dev-clone.sh

# finish
sudo dnf upgrade -y --refresh && flatpak update -y

cd ~/.dotfiles || exit 1
echo "<--- CD'd into ~/.dotfiles, time to stow adopt... --->"

# HACK: I need to repeat stow twice. First so that if files exist already, those files overwrite
# this git repo's files, then I reset this repo and run stow again.
# all this because git stow can't overwrite files / directories if they are already present.
stow --verbose --adopt cmus git kitty ghostty tmux zsh nvim opencode copilot
git add . && git reset --hard
stow --verbose --adopt cmus git kitty ghostty tmux zsh nvim opencode copilot

echo "<--- installation finished. --->"
