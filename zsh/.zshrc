# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME="robbyrussell"

# Plugins
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

# Completions installed outside Homebrew (e.g. the sentry CLI). Added before
# Oh My Zsh so its compinit picks them up.
[[ -d $HOME/.local/share/zsh/site-functions ]] && fpath=("$HOME/.local/share/zsh/site-functions" $fpath)

source $ZSH/oh-my-zsh.sh

# ===== Human or agent =====
# Coding agents (Claude Code, Codex, ...) source this file to build the shell
# they run commands in. Aliases that replace standard commands (ls -> eza,
# cat -> bat, cd -> z) break their POSIX flags, so .zsh_aliases loads those
# only when a person is at a terminal.
if [[ -o interactive && -t 0 && -t 1 && -z ${CLAUDECODE-} && -z ${AI_AGENT-} ]]; then
  DOTFILES_HUMAN_TTY=1
else
  DOTFILES_HUMAN_TTY=0
fi

# ===== PATH Configuration =====
export PATH="$HOME/.local/bin:$PATH"

# ===== Locale =====
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# ===== Version Managers =====

# NVM (Node Version Manager)
# Sourcing nvm.sh costs ~300 ms per shell. When the default alias is a version
# number, put that version on PATH directly and load nvm on the first `nvm` call.
export NVM_DIR="$HOME/.nvm"
DOTFILES_NVM_SH=/opt/homebrew/opt/nvm/nvm.sh
[[ -s $DOTFILES_NVM_SH ]] || DOTFILES_NVM_SH=$NVM_DIR/nvm.sh
if [[ -s $DOTFILES_NVM_SH ]]; then
  _nvm_default=
  [[ -r $NVM_DIR/alias/default ]] && _nvm_default=$(<$NVM_DIR/alias/default)
  _nvm_versions=()
  # "24" or "v24.1.0" -> newest installed match; lts/* or node resolve to nothing here.
  [[ -n $_nvm_default ]] && _nvm_versions=( $NVM_DIR/versions/node/v${_nvm_default#v}(|.*)(N/nOn) )
  if (( ${#_nvm_versions} )); then
    path=("$_nvm_versions[1]/bin" $path)
    nvm() {
      unfunction nvm
      source "$DOTFILES_NVM_SH" --no-use
      nvm "$@"
    }
  else
    source "$DOTFILES_NVM_SH"
  fi
  unset _nvm_default _nvm_versions
fi

# Rbenv (Ruby)
if command -v rbenv 1>/dev/null 2>&1; then
  eval "$(rbenv init - zsh)"
fi

# ===== Modern CLI Tools =====

# fzf - Fuzzy finder
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# zoxide - Smart cd. Humans only: its hook runs on every cd and would fill the
# jump database with agent directories.
if (( DOTFILES_HUMAN_TTY )) && command -v zoxide 1>/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

# bat - Better cat
export BAT_THEME="TwoDark"

# ===== Aliases =====
[ -f ~/.zsh_aliases ] && source ~/.zsh_aliases

# ===== Environment Variables & Secrets =====
# Load local environment variables (API keys, etc.)
# This file is gitignored and machine-specific
[ -f ~/.env.local ] && source ~/.env.local

# ===== Platform-Specific Configuration =====
[[ "$(uname)" == "Darwin" ]] && [ -f ~/.zshrc.darwin ] && source ~/.zshrc.darwin
[[ "$(uname)" == "Linux" ]] && [ -f ~/.zshrc.linux ] && source ~/.zshrc.linux
