# On Linux, ~/.profile usually sources ~/.bashrc, which sources this file.
# Bail out of the nested call instead of looping forever.
[ -n "$_BASH_PROFILE_LOADING" ] && return;
_BASH_PROFILE_LOADING=1;

# Load the shell dotfiles, and then some:
# * ~/.path can be used to extend `$PATH`.
# * ~/.extra can be used for other settings you don’t want to commit.
for file in ~/.{path,bash_prompt,exports,aliases,functions,extra}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;

# fzf key bindings and completion
# (older distro builds of fzf don't support --bash)
command -v fzf &> /dev/null && eval "$(fzf --bash 2> /dev/null)";

# nvm
[ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ] && \. "$HOMEBREW_PREFIX/opt/nvm/nvm.sh";
[ -s "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" ] && \. "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm";

# Kubernetes aliases (https://github.com/ahmetb/kubectl-aliases)
[ -f ~/.kubectl_aliases ] && source ~/.kubectl_aliases;

# Google Cloud SDK shell completion
[ -f "$HOME/google-cloud-sdk/completion.bash.inc" ] && . "$HOME/google-cloud-sdk/completion.bash.inc";

[ -f ~/.profile ] && source ~/.profile;

unset _BASH_PROFILE_LOADING;
