#!/usr/bin/env bash

# Borrowed from https://github.com/mathiasbynens/dotfiles
#
# Usage: source bootstrap.sh [--force|-f] [--brew]
#   --force, -f  Don't ask before overwriting files in your home directory
#   --brew       Install Homebrew if it's missing, then install the Brewfile

cd "$(dirname "${BASH_SOURCE}")";

git pull origin master;

function doIt() {
	rsync --exclude ".git/" \
		--exclude ".DS_Store" \
		--exclude ".gitignore" \
		--exclude "bootstrap.sh" \
		--exclude "Brewfile" \
		--exclude "README.md" \
		--exclude "LICENSE" \
		-avh --no-perms . ~;
	# SSH refuses configs that others can write to
	chmod 700 ~/.ssh;
	chmod 600 ~/.ssh/config;
	source ~/.bash_profile;
}

function installBrew() {
	if ! command -v brew &> /dev/null; then
		/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)";
		# Put the new brew on PATH for the rest of this session
		if [ -x /opt/homebrew/bin/brew ]; then
			eval "$(/opt/homebrew/bin/brew shellenv)";
		elif [ -x /usr/local/bin/brew ]; then
			eval "$(/usr/local/bin/brew shellenv)";
		fi;
	fi;
	if command -v brew &> /dev/null; then
		brew bundle --file=Brewfile;
	else
		echo "Homebrew is not available; skipping Brewfile." >&2;
	fi;
}

FORCE=false;
BREW=false;
for arg in "$@"; do
	case "$arg" in
		--force|-f) FORCE=true ;;
		--brew) BREW=true ;;
		*) echo "Unknown option: $arg" >&2 ;;
	esac;
done;
unset arg;

if ! $FORCE; then
	read -p "This may overwrite existing files in your home directory. Are you sure? (y/n) " -n 1;
	echo "";
	[[ $REPLY =~ ^[Yy]$ ]] && FORCE=true;
fi;

if $FORCE; then
	$BREW && installBrew;
	doIt;
fi;

unset doIt installBrew FORCE BREW;
