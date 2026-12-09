# must load after compinit (see zsh/zshrc.symlink) — the sdk script runs its own
# partial-fpath compinit if compdef isn't defined yet, which poisons ~/.zcompdump
source /opt/homebrew/share/google-cloud-sdk/completion.zsh.inc
