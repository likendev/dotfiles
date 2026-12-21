# p10k instant prompt: keep at top
if [[ -r "${XDG_CACHE_HOME}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# oh-my-zsh
export ZSH="$ZDOTDIR/ohmyzsh"
export HISTFILE="$XDG_STATE_HOME/zsh/history"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)  # syntax-highlighting must be last
source $ZSH/oh-my-zsh.sh
[[ -f $ZDOTDIR/.p10k.zsh ]] && source $ZDOTDIR/.p10k.zsh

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
