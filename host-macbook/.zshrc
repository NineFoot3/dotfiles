# #################### #
# Macbook local bashrc #
# #################### #
# --- PATH's --- #
export PATH="$HOME/.local/bin:$PATH" # Claude CLI

# Exports
#
export EDITOR=nano
export VISUAL=micro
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

# Cat > Bat
if command -v batcat &>/dev/null; then
  alias cat='batcat --style=plain'
elif command -v bat &>/dev/null; then
  alias cat='bat --style=plain'
fi

# LS > EZA
if command -v eza &>/dev/null; then
  alias la='eza -aa --long --group --mounts --group-directories-first --icons=auto'
  alias la2='eza -aa --recurse --level 2 --long --group --mounts --group-directories-first --icons=auto'
  alias la3='eza -aa --recurse --level 3 --long --group --mounts --group-directories-first --icons=auto'
  alias lt='eza --all --mounts --tree --level 1 --group-directories-first --icons --hyperlink'
  alias lt2='eza --all --mounts --tree --level 2 --group-directories-first --icons --hyperlink'
  alias lt3='eza --all --mounts --tree --level 3 --group-directories-first --icons --hyperlink'
fi
