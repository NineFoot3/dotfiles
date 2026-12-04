# #################### #
# Macbook local bashrc #
# #################### #
# PATH's
export PATH="$HOME/.local/bin:$PATH"

# Exports
#
export EDITOR=nvim
export VISUAL=nvim
export HOMEBREW_NO_ENV_HINTS=1 # HomeBrew Hints
# Enable this if things like Nano don't work while ssh'd
export TERM=xterm

# Prompt
#
# Settings: Magenta dir, and bold > (the fallback prompt if Starship fails)
PROMPT='%F{magenta}%~%f %B>%b %# '
# Starship prompt. This must be kept below previous PROMPT to work
if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
fi

# History
#
HISTSIZE=10000
SAVEHIST=100000
setopt HIST_IGNORE_SPACE   # a leading space keeps a command out of history
setopt INC_APPEND_HISTORY  # write each command as it runs
setopt EXTENDED_HISTORY    # timestamps

# Aliases
#
alias ..='cd ..'
alias ....='cd ../..'
alias ......='cd ../../..'
alias ........='cd ../../../..'
alias ..........='cd ../../../../..'
alias cdlab='cd ~/git/lab'
alias cddotfiles='cd ~/git/dotfiles'
alias profileupdate='. ~/.zshrc'
alias profileedit='nano ~/.zshrc'
alias aerospaceedit='micro ~/.aerospace.toml:$(grep -n "on-window-detected" ~/.aerospace.toml | head -1 | cut -d: -f1)'

# bat (better cat)
#
if command -v batcat &>/dev/null; then
  alias cat='batcat --style=plain'
elif command -v bat &>/dev/null; then
  alias cat='bat --style=plain'
fi

# eza (better ls)
#
if command -v eza &>/dev/null; then
  alias la='eza -aa --long --group --mounts --group-directories-first --time-style="+%b %d %H:%M"'
  alias laa='eza -aa --inode --long --links --group --mounts --group-directories-first --time-style="+%b %d %H:%M"'
  alias lt='eza --all --mounts --tree --level 1 --group-directories-first --hyperlink'
  alias lt2='eza --all --mounts --tree --level 2 --group-directories-first --hyperlink'
  alias lt3='eza --all --mounts --tree --level 3 --group-directories-first --hyperlink'
else
  # No eza detected: plain ls. laa adds inode numbers
  alias la='ls -lah'
  alias laa='ls -lahi'
fi
# EZA's hard links count 2 or higher triggers a bright yellow background
# That makes the number difficult to read
# This changes the background color for that specifically
# 36 = cyan, 34 = blue, 32 = green, 2 = dimmed, and 0 = disabled
export EZA_COLORS="lm=34"
