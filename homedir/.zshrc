# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.

# direnv must run its first export above the instant-prompt block, since its
# "direnv: loading ..." message can't be suppressed once inside the capture
# window. See: https://github.com/romkatv/powerlevel10k#instant-prompt
(( ${+commands[direnv]} )) && emulate zsh -c "$(direnv export zsh)"

if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Machine-local shell settings — NOT tracked, NOT synced to other machines.
# Put private/proprietary or per-machine config in ~/.zshrc.local (created by
# install.sh). Keeps this committed .zshrc clean across machines.
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

ZSH="$HOME/.dotfiles/oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(z git docker node npm brew gcloud kubectl fzf common-aliases colored-man-pages extract)
source "$ZSH/oh-my-zsh.sh"

# NVM initialization (added by install.sh)
export NVM_DIR="$HOME/.nvm"
[ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"
[ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

HOMEBREW_COMMAND_NOT_FOUND_HANDLER="$(brew --repository)/Library/Homebrew/command-not-found/handler.sh"
if [ -f "$HOMEBREW_COMMAND_NOT_FOUND_HANDLER" ]; then
  source "$HOMEBREW_COMMAND_NOT_FOUND_HANDLER";
fi

alias c="clear"
alias sv="source .venv/bin/activate"
alias python="python3"
alias pip="pip3"
alias ll="ls -lahF --color"

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/deepakraj-m5-per/.lmstudio/bin"
# End of LM Studio CLI section

[[ "$TERM_PROGRAM" == "kiro" ]] && . "$(kiro --locate-shell-integration-path zsh)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

