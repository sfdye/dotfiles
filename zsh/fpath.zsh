#add each topic folder to fpath so that they can add functions and completion scripts
for topic_folder ($ZSH/*) if [ -d $topic_folder ]; then  fpath=($topic_folder $fpath); fi;

# Homebrew completions (docker, docker-compose, etc.) — system zsh doesn't include these by default
if [ -d /opt/homebrew/share/zsh/site-functions ]; then fpath=(/opt/homebrew/share/zsh/site-functions $fpath); fi
