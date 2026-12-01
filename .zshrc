# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# basics
set -o vi

HISTSIZE=5000
SAVEHIST=5000
HISTFILE=~/.zsh_history

autoload -Uz compinit
compinit

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

source ~/.local/share/zinit/zinit.git/zinit.zsh

# annexes
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

# p10k
zinit ice depth=1
zinit light romkatv/powerlevel10k

[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh

# plugins
zinit ice wait"0" lucid
zinit light zsh-users/zsh-autosuggestions

zinit ice wait"0" lucid atload"_zsh_autosuggest_start"
zinit light zdharma-continuum/fast-syntax-highlighting

zstyle ':completion:*' use-cache on
zstyle ':completion::complete:*' cache-path ~/.zcompcache

autoload -Uz compinit
compinit -C

zinit ice wait"0" lucid blockf
zinit light zsh-users/zsh-completions

# keybinds
_up_accept_or_search() {
  if [[ -n $POSTDISPLAY ]]; then
    zle autosuggest-accept
  else
    zle up-line-or-beginning-search
  fi
}
zle -N _up_accept_or_search
bindkey '^[OA' _up_accept_or_search
bindkey '^[OB' down-line-or-beginning-search

# other
setopt promptsubst

### End of Zinit's installer chunk

. "$HOME/.aliases"
### End of Zinit's installer chunk
