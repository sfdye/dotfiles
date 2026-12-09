# Zendesk CLI tools call compdef at source time, so they must load after
# compinit (see zsh/zshrc.symlink) — otherwise "command not found: compdef"
if [[ -n $ZENDESK_CODE_DIR ]]; then
  [[ -f $ZENDESK_CODE_DIR/kubectl_config/dotfiles/kubectl_stuff.bash ]] && \
    source $ZENDESK_CODE_DIR/kubectl_config/dotfiles/kubectl_stuff.bash
  [[ -f $ZENDESK_CODE_DIR/scooter/scripts/shell/scooter.sh ]] && \
    source $ZENDESK_CODE_DIR/scooter/scripts/shell/scooter.sh
fi
