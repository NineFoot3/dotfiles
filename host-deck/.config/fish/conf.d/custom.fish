# ~/.config/fish/conf.d/custom.fish

# cd
alias cduniversal='cd /mnt/backups_all/universal'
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

# Exports
#
# default: Text editor
set -x EDITOR nano
# Complex text editor
set -x VISUAL nvim
# Add local/bin to PATH
fish_add_path $HOME/.local/bin

# Profile editing
#
# update profile (re-runs conf.d + config.fish + prompt-event overrides)
alias profileupdate='exec fish'
# modify host's fishrc
alias profileedit='nano ~/.config/fish/conf.d/custom.fish'

# Replace cat with bat/batcat
if command -q batcat
    alias cat='batcat --style=plain'
else if command -q bat
    alias cat='bat --style=plain'
end

# eza
function __richard_init --on-event fish_prompt
    if command -q eza
        alias la='eza -aa --long --group --mounts --group-directories-first --time-style="+%b %d %H:%M"'
        alias laa='eza -aa --inode --long --links --group --mounts --group-directories-first --time-style="+%b %d %H:%M"'
        alias la2='eza -aa --recurse --level 2 --long --group --mounts --group-directories-first --icons=auto'
        alias la3='eza -aa --recurse --level 3 --long --group --mounts --group-directories-first --icons=auto'
        alias lt='eza --all --mounts --tree --level 1 --group-directories-first --icons --hyperlink'
        alias lt2='eza --all --mounts --tree --level 2 --group-directories-first --icons --hyperlink'
        alias lt3='eza --all --mounts --tree --level 3 --group-directories-first --icons --hyperlink'
    end
    functions --erase __richard_init
end
set -x EZA_COLORS "lm=34"
