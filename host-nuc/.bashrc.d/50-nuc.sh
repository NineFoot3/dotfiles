# Nuc specific bashrc

# System specific aliases
alias updateerrthangedit='$EDITOR /home/richard/.local/bin/updateerrthang'

# Caddy
alias caddyvalidate='docker exec caddy caddy validate --config /etc/caddy/Caddyfile'
alias caddyreload='docker restart caddy'
