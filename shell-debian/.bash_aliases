   # Debian's .bashrc loads this file but has no .bashrc.d loop. This adds one.
   if [ -d ~/.bashrc.d ]; then
       for rc in ~/.bashrc.d/*; do
           [ -f "$rc" ] && . "$rc"
       done
       unset rc
   fi
