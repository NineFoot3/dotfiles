source /usr/share/cachyos-fish-config/cachyos-config.fish

# No greeting. Overrides CachyOS's fastfetch greeting; the shared motd
# (lab repo, motd.yml) shows on SSH logins instead.
function fish_greeting
end

# Starship prompt. Keep last: it defines fish_prompt.
if status is-interactive; and command -q starship
    starship init fish | source
end
