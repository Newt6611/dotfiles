# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH


export PATH=/usr/local/bin:$PATH
export PATH=$PATH:/opt/homebrew/bin
export PATH=$PATH:$GOPATH/bin
export ZSH="$HOME/.oh-my-zsh"

export SOPS_AGE_KEY_FILE=~/strike.txt
export EDITOR=nvim
export VISUAL=nvim

ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git)

source $ZSH/oh-my-zsh.sh


eval "$(zoxide init --cmd cd zsh)"

export XDG_CONFIG_HOME="$HOME/.config"
export SSH_AUTH_SOCK=$HOME/.bitwarden-ssh-agent.sock
# export TERM = "xterm-256color"

#######
alias lg="lazygit"
alias l="git log --oneline --graph"
alias nv="nvim"

alias ls="exa"
alias ll="exa -alh"
alias tree="exa --tree"
#######

alias note="/Users/newt/Google\ Drive/My\ Drive/Obsidian"
# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
