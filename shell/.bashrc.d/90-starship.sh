# Starship prompt. Load last: it sets PS1 and hooks PROMPT_COMMAND.
if command -v starship &>/dev/null; then
    eval "$(starship init bash)"
fi
