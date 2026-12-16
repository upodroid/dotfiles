# Load the shell dotfiles, and then some:
# * ~/.path can be used to extend `$PATH`.
# * ~/.extra can be used for other settings you don’t want to commit.
for file in ~/.{path,bash_prompt,exports,aliases,functions,extra}; do
	[ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;

# fzf key bindings and completion
command -v fzf &> /dev/null && eval "$(fzf --bash)";

# nvm
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh";
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm";

# Kubernetes aliases (https://github.com/ahmetb/kubectl-aliases)
[ -f ~/.kubectl_aliases ] && source ~/.kubectl_aliases;

# Google Cloud SDK shell completion
[ -f "$HOME/google-cloud-sdk/completion.bash.inc" ] && . "$HOME/google-cloud-sdk/completion.bash.inc";

[ -f ~/.profile ] && source ~/.profile;
