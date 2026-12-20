#!/usr/bin/env bash

source ./helpers.sh

set -euo pipefail

script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
dry_run=true
#colour the informative messages
info="\033[31m[INFO]\033[0m"
dry_msg="\033[33m[DRY]\033[0m "


# nvim #
nvim() {
	log rm -rf config/nvim/*
	log cp -r $HOME/.config/nvim/* config/nvim
}


# vim #
vim() {
	log rm -rf config/vim/*
	log cp -r $HOME/.vim/* config/vim
}


# alacritty #
alacritty() {
	log rm -rf config/alacritty/*
	log cp -r $HOME/.config/alacritty/* config/alacritty
}


# kitty #
kitty() {
	log rm -rf config/kitty/*
	log cp -r $HOME/.config/kitty/* config/kitty
}


# helix #
helix() {
	log rm -rf config/helix/*
	log cp -r $HOME/.config/helix/* config/helix
}


# zed #
zed() {
	log rm -rf config/zed/*
	log cp -r $HOME/.config/zed/* config/zed
}


# nano #
nano() {
	# log rm -rf config/nano/*
	echo "$script_dir"
	log cp "$HOME/.config/nano/*" "config/"
}


# hyprland #
hyprland() {
	log rm -rf config/hypr/*
	log cp -r $HOME/.config/hypr/* config/hypr
}


# fabric #
fabric() {
	log rm -rf config/fabric/*
	log cp -r $HOME/.config/fabric/* config/fabric
	log rm -rf config/fabric/__pycache__
}


# waybar #
waybar() {
	log rm -rf config/waybar/*
	log cp -r $HOME/.config/waybar/* config/waybar
}


# eww #
eww() {
	log rm -rf config/eww/*
	log cp -r $HOME/.config/eww/* config/eww
}


# configs #
config() {
	log cp -r "$HOME/.bashrc" "config/bashrc"
	log cp -r "$HOME/.bash_profile" "config/bash_profile"
	log cp    "$HOME/.local/share/applications/org.gnome.Evince.desktop" "config/org.gnome.Evince.desktop"
	log rm -rf "config/evince"
	log cp -r "$HOME/main/.evince/" "config/evince/"
	log cp -r "$HOME/.zshrc config/zshrc"
	log cp -r "$HOME/.zprofile config/zprofile"
}


# run all the funcs
all() {
	nvim
	vim
	alacritty
	helix
	zed
	nano
	hyprland
	fabric
	waybar
	config
}


log() {
	if [[ "$dry_run" == true ]]; then
		printf "$dry_msg $*\n"
	else
		printf "$info $*\n"
		eval "$@"
	fi
}


main() {
	args=()
	for arg in "$@"; do
		case "$arg" in
			--run) dry_run=false ;;
			--help) help_copytorepo; exit 0 ;;
			*) args+=("$arg") ;;
		esac
	done

	if [[ ${#args[@]} -eq 0 ]]; then
		help_copytorepo
	else
		for argument in "${args[@]}"; do
			if declare -f "$argument" > /dev/null; then
				"$argument"
			else
				echo "Unknown argument: $argument"
				exit 1
			fi
		done
	fi
}

main "$@"
