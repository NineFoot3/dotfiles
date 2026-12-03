# Techtop specific bashrc

# System specific aliases
alias updateerrthangedit='nano /home/richard/.local/bin/updateerrthang'

# Palworld
#
# Play it safe - do not use any special characters
palworld-announce() {
  docker exec -it palworld rest-cli announce "{\"message\": \"$*\"}"
}
alias palworld-players='docker exec -it palworld rest-cli players'
alias palworld-info='docker exec -it palworld rest-cli info'
alias palworld-save='docker exec -it palworld rest-cli save'
alias palworld-metrics='docker exec -it palworld rest-cli metrics'
# How to use palworld-shutdown
# Example: palworld-shutdown 60 Shutting server down
# Meaning: Server broadcast "Shutting server down" with a 60 second timer
# 300 = 5min
# 1800 = 30min
# 3600 = 1hr
palworld-shutdown() {
  local wait="$1"
  shift
  docker exec -it palworld rest-cli shutdown "{\"waittime\": $wait, \"message\": \"$*\"}"
}
