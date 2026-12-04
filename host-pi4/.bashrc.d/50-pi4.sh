# Pi4 specific .bashrc

# System specific aliases
alias updateerrthangedit='nano /home/richard/.local/bin/updateerrthang'

# "ntfylog" = Everything currently cached, all topics
# "ntfylog miniflux" = Just the miniflux topic
# $1 goes into the SQL, so it's checked against ntfy's own topic rules first
# (letters, digits, - and _, max 64). Nothing else can reach the query.
ntfylog() {
  if [ -n "$1" ] && ! [[ "$1" =~ ^[A-Za-z0-9_-]{1,64}$ ]]; then
    echo "ntfylog: not a valid topic name: $1" >&2
    return 1
  fi
  if [ -n "$1" ]; then
    sqlite3 -header -column /var/cache/ntfy/cache.db \
      "SELECT datetime(time, 'unixepoch', 'localtime') AS sent, topic, title, message FROM messages WHERE topic='$1' ORDER BY time DESC;"
  else
    sqlite3 -header -column /var/cache/ntfy/cache.db \
      "SELECT datetime(time, 'unixepoch', 'localtime') AS sent, topic, title, message FROM messages ORDER BY time DESC;"
  fi
}
