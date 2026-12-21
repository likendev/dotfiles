# oh-my-zsh
export ZSH="$ZDOTDIR/ohmyzsh"
export HISTFILE="$XDG_STATE_HOME/zsh/history"
ZSH_THEME=""  # prompt comes from starship (bottom of file)
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)  # syntax-highlighting must be last
source $ZSH/oh-my-zsh.sh

# editor + aliases
export EDITOR=nvim VISUAL=nvim
alias vim=nvim ll="ls -al" lg=lazygit
alias zshconf="nvim $ZDOTDIR/.zshrc" source-zsh="source $ZDOTDIR/.zshrc"
_clear_screen() { zle clear-screen; tmux clear-history 2>/dev/null }
zle -N _clear_screen
bindkey '^L' _clear_screen

# PATH (installers may append lines below; move them here)
export PNPM_HOME=~/.local/share/pnpm
path=(~/.local/bin $PNPM_HOME $path)

# tools
eval "$(fnm env --use-on-cd)"
export GPG_TTY=$TTY
eval "$(starship init zsh)"
