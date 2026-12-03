# desk specific bashrc
# The command "updateerrthang" is in /home/richard/.local/bin/

# Aliases
alias cdnasusb='cd /mnt/nasusb'
alias cdobsidian='cd /mnt/data/syncthing/obsidian/brain'
alias cdcryptomator='cd /home/richard/.local/share/Cryptomator/mnt/'
alias cdappimages='cd /mnt/data/appimages'
alias updateerrthangedit='nano /home/richard/.local/bin/updateerrthang'
alias caddyedit='$EDITOR ~/git/lab/ansible/files/caddy/Caddyfile'

# Flatpak-made aliases
alias protontricks='flatpak run com.github.Matoking.protontricks'
alias protontricks-launch='flatpak run --command=protontricks-launch com.github.Matoking.protontricks'

# Ansible
# Deploy a host's containers from the lab repo. Usage: labup <deck|nuc|pi4|techtop> [flags]
labup() {
  if [ -z "$1" ]; then
    echo "usage<examples>: labup <playbook: deck|nuc|shares|borg> [flags: --check --diff -K]" >&2
    return 1
  fi
  (cd ~/git/lab/ansible && ansible-playbook "playbooks/$1.yml" "${@:2}")
}
# Run ansible-vault from the lab folder so it finds ansible.cfg and the vault password file
labvault() {
    if [ $# -eq 0 ]; then
        echo "Usage: labvault [command] [path]. Example: labvault edit group_vars/all/vault.yml"
        return 1
    fi
    (cd ~/git/lab/ansible && ansible-vault "$@")
}
# Install/upgrade Ansible collections to the versions pinned in requirements.yml
labgalaxy() {
  (cd ~/git/lab/ansible && ansible-galaxy collection install -r requirements.yml --upgrade)
}

# Exports
#
# HomeBrew
[ -f /home/linuxbrew/.linuxbrew/bin/brew ] && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
# Set TERM to xterm so things like the nano command work when you ssh
TERM=xterm
# Kitty: If installed, set as default terminal
command -v kitty &>/dev/null && export TERMINAL=kitty
