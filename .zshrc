# -----------------------------------------------------------------------------
# Environment
# -----------------------------------------------------------------------------
export XDG_CONFIG_HOME=$HOME/.config
export XDG_CACHE_HOME=$HOME/.cache
export VISUAL=nvim
export EDITOR=nvim
export ZSH="$HOME/.oh-my-zsh"
export NVM_DIR="$HOME/.nvm"
export PYENV_ROOT="$HOME/.pyenv"
export LIQUIBASE_HOME=/opt/homebrew/opt/liquibase/libexec
export ZK_NOTEBOOK_DIR="$HOME/Documents/notes"
export DBUS_SESSION_BUS_ADDRESS="unix:path=$DBUS_LAUNCHD_SESSION_BUS_SOCKET" # required for zathura

# Prompt (typewritten)
ZSH_THEME=""
export TYPEWRITTEN_RELATIVE_PATH="adaptive"
export TYPEWRITTEN_PROMPT_LAYOUT="singleline"

# Docker / k9s
export DOCKER_HOST="unix://${HOME}/.colima/default/docker.sock"
export KUBE_EDITOR=nvim
export K9S_SKIN="gruvbox-material-dark-hard"

# -----------------------------------------------------------------------------
# PATH
# -----------------------------------------------------------------------------
export PATH="/opt/homebrew/opt/openjdk@11/bin:$PATH"
export PATH="/usr/local/bin:$PATH"
export PATH="$HOME/go/bin:$PATH"
export PATH="$PYENV_ROOT/bin:$PATH"
export PATH="/opt/homebrew/opt/curl/bin:$PATH"
export PATH="$HOME/.local/share/nvim/mason/bin:$PATH"

# -----------------------------------------------------------------------------
# Shell plugins
# -----------------------------------------------------------------------------
source $ZSH/oh-my-zsh.sh

# fzf (Homebrew): completion + Ctrl-r/Ctrl-t/Alt-c key bindings
if command -v fzf >/dev/null 2>&1; then
    source /opt/homebrew/opt/fzf/shell/completion.zsh
    source /opt/homebrew/opt/fzf/shell/key-bindings.zsh
fi

source /opt/homebrew/etc/profile.d/z.sh
source ~/zsh-helper/helper-functions.sh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# -----------------------------------------------------------------------------
# Tool initialization
# -----------------------------------------------------------------------------
# pyenv
eval "$(pyenv init --path)"
eval "$(pyenv init -)"
eval "$(pyenv virtualenv-init -)"

# jenv
eval "$(jenv init -)"

# nvm
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion

# typewritten prompt
autoload -U promptinit; promptinit
prompt typewritten

# -----------------------------------------------------------------------------
# Functions
# -----------------------------------------------------------------------------
_fzf_compgen_path() {
    # overriding the fzf default find command to use ripgrep
    rg --files --hidden --glob '!.git' --glob '!Library' --glob '!Music'
}

function nvimvenv {
  if [[ -e "$VIRTUAL_ENV" && -f "$VIRTUAL_ENV/bin/activate" ]]; then
    source "$VIRTUAL_ENV/bin/activate"
    command nvim $@
    deactivate
  else
    command nvim $@
  fi
}

# -----------------------------------------------------------------------------
# Aliases
# -----------------------------------------------------------------------------
alias lsf='function _lsf(){ (cd $(dirname "$1") && echo $(pwd)/$(basename "$1")) };_lsf' # get absolute path
alias config='/usr/bin/git --git-dir=$HOME/Documents/system-config/dotfiles --work-tree=$HOME'
alias work-firefox='nohup /Applications/Firefox.app/Contents/MacOS/firefox -P "Work" -no-remote > /dev/null 2>&1 &'
alias finance-firefox='nohup /Applications/Firefox.app/Contents/MacOS/firefox -P "Finance" -no-remote > /dev/null 2>&1 &'
alias personal-firefox='nohup /Applications/Firefox.app/Contents/MacOS/firefox -P "Personal" -no-remote > /dev/null 2>&1 &'
alias vlime='rlwrap sbcl --load ~/.local/share/nvim/plugged/vlime/lisp/start-vlime.lisp'
alias sbcl-repl='rlwrap sbcl --eval "(ql:quickload :swank)"  --eval "(swank:create-server :dont-close t)"'
alias vim=nvim
alias pvim='pipenv run nvim'

# -----------------------------------------------------------------------------
# Key bindings
# -----------------------------------------------------------------------------
bindkey '^ ' forward-word

# bun completions
[ -s "/Users/niranjan/.bun/_bun" ] && source "/Users/niranjan/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
