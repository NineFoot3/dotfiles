# Bashrc for all systems

# cd
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'
alias cdstorage='cd /mnt/storage'
alias cdbackups='cd /mnt/backups'
alias cdlab='cd ~/git/lab'
alias cddotfiles='cd ~/git/dotfiles'

# Borg Backup
#
# repo compression/dedupe
alias borginfo='sudo borg info /mnt/backups/borg'
# list repo backup entries
alias borglist='sudo borg list /mnt/backups/borg'

# History
#
# make shell 'append' instead of 'replace' to ~/.bash_history
shopt -s histappend
# latest commands kept in memory during session
HISTSIZE=10000
# line limit for ~/.bash_history
HISTFILESIZE=100000
# add a timestamp to each command
HISTTIMEFORMAT='%F %T  '
# write each cmd to file as soon as its ran
PROMPT_COMMAND='history -a'

# Exports
#
# default: Text editor
export EDITOR=nvim
# default: Complex text editor
export VISUAL=nvim
# add ~/.local/bin to PATH if it's not there
case ":$PATH:" in *":$HOME/.local/bin:"*) ;; *) export PATH="$HOME/.local/bin:$PATH" ;; esac
# HomeBrew - Hide hints
export HOMEBREW_NO_ENV_HINTS=1

# Profile editing
#
# update profile (.bashrc)
alias profileupdate='. ~/.bashrc'
# modify host's bashrc
alias profileedit='$EDITOR ~/.bashrc.d/50-$HOSTNAME.sh'
# modify shared bashrc
alias profileuniedit='$EDITOR ~/.bashrc.d/10-universal.sh'

# git prompt (path differs per distro; fall back to no-op if not found)
for f in \
    /usr/share/git-core/contrib/completion/git-prompt.sh \
    /usr/lib/git-core/git-sh-prompt \
    /opt/homebrew/etc/bash_completion.d/git-prompt.sh \
    /Library/Developer/CommandLineTools/usr/share/git-core/git-prompt.sh
do
    [ -r "$f" ] && . "$f" && break
done
declare -F __git_ps1 >/dev/null || __git_ps1() { :; }

GIT_PS1_SHOWDIRTYSTATE=1	# * unstaged changed, + staged changes
GIT_PS1_SHOWUNTRACKEDFILES=1	# % untracked files
GIT_PS1_SHOWSTASHSTATE=1	# $ something is stashed
GIT_PS1_SHOWUPSTREAM=auto	# < behind, > ahead, = in sync, <> diverged

# PS1
#
# normal: (green)hostname (blue)directory (yellow)(git) (white/bold)>
# in DistroBox: (green)hostname:(magenta)boxname (blue)directory (yellow)(git) (white/bold)>
if [ -n "$CONTAINER_ID" ]; then
    PS1='\[\e[1;32m\]\h\[\e[0m\]:\[\e[1;35m\]$CONTAINER_ID\[\e[0m\] \[\e[1;34m\]\w\[\e[0m\]\[\e[1;33m\]$(__git_ps1 " (%s)")\[\e[0m\] \[\e[1;37m\]>\[\e[0m\] \$ '
else
    PS1='\[\e[1;32m\]\h\[\e[0m\] \[\e[1;34m\]\w\[\e[0m\]\[\e[1;33m\]$(__git_ps1 " (%s)")\[\e[0m\] \[\e[1;37m\]>\[\e[0m\] \$ '
fi

# cat > bat
if command -v batcat &>/dev/null; then
  alias cat='batcat --style=plain'
elif command -v bat &>/dev/null; then
  alias cat='bat --style=plain'
fi

# eza
if command -v eza &>/dev/null; then
  alias la='eza -aa --long --group --mounts --group-directories-first --time-style="+%b %d %H:%M"'
  alias laa='eza -aa --inode --long --links --group --mounts --group-directories-first --time-style="+%b %d %H:%M"'
  alias lt='eza --all --mounts --tree --level 1 --group-directories-first --hyperlink'
  alias lt2='eza --all --mounts --tree --level 2 --group-directories-first --hyperlink'
  alias lt3='eza --all --mounts --tree --level 3 --group-directories-first --hyperlink'
else
  # No eza (junkyard: not in RHEL or EPEL 10): plain ls. laa adds inode numbers.
  alias la='ls -lah'
  alias laa='ls -lahi'
fi
# EZA's hard links count 2 or higher triggers a bright yellow background
# That makes the number difficult to read
# This changes the background color for that specifically
# 36 = cyan, 34 = blue, 32 = green, 2 = dimmed, and 0 = disabled
export EZA_COLORS="lm=34"
