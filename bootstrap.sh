#!/usr/bin/env bash

# Borrowed from https://github.com/mathiasbynens/dotfiles
#
# Usage: source bootstrap.sh [--force|-f] [--brew]
#   --force, -f  Don't ask before overwriting files in your home directory
#   --brew       Install Homebrew if it's missing, then install the Brewfile
#
# Works on macOS and Linux. In GitHub Codespaces (CODESPACES=true), which runs
# this script automatically without a terminal, both flags are implied.

cd "$(dirname "${BASH_SOURCE}")";

git pull origin master;

function doIt() {
	local excludes=(--exclude=.git --exclude=.DS_Store --exclude=.gitignore \
		--exclude=bootstrap.sh --exclude=Brewfile --exclude=README.md --exclude=LICENSE);
	if command -v rsync &> /dev/null; then
		rsync "${excludes[@]}" -avh --no-perms . ~;
	else
		# Minimal Linux images often lack rsync
		tar -cf - "${excludes[@]}" . | tar -xvf - -C ~;
	fi;
	# SSH refuses configs that others can write to
	chmod 700 ~/.ssh;
	chmod 600 ~/.ssh/config;
	source ~/.bash_profile;
}

function installBrew() {
	if ! command -v brew &> /dev/null; then
		# NONINTERACTIVE skips the installer's "Press RETURN" prompt, but it
		# then only uses `sudo -n`, so cache sudo credentials first.
		command -v sudo &> /dev/null && sudo -v;
		NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)";
		# Put the new brew on PATH for the rest of this session
		for b in /opt/homebrew/bin/brew /usr/local/bin/brew /home/linuxbrew/.linuxbrew/bin/brew "$HOME/.linuxbrew/bin/brew"; do
			if [ -x "$b" ]; then
				eval "$("$b" shellenv)";
				break;
			fi;
		done;
		unset b;
	fi;
	if command -v brew &> /dev/null; then
		HOMEBREW_CODESPACES="${CODESPACES-}" brew bundle --file=Brewfile;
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

# Codespaces runs this unattended, and Homebrew isn't preinstalled there
if [ "${CODESPACES-}" = "true" ]; then
	FORCE=true;
	BREW=true;
fi;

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
