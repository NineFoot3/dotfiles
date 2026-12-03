# About me

- Richard. Works in IT (hardware repair, troubleshooting, end-user support). Working toward Linux admin, RHEL/SELinux focus.
- Comfortable on Linux. Wants to understand *why* things work, not just copy commands.
- Homelab-first and privacy-conscious: self-host where practical, keep critical infra on stable always-on devices, avoid mainstream cloud services.

# How to work with me

- Be direct and concise. If I'm wrong, say so and explain why. No softening.
- Use US English spelling (color, not colour).
- Ask before a long or wide-reaching change if the intent is ambiguous.
- When giving steps I'll run by hand: strictly in order, name the machine at the start of each step, one action per step, no "run that elsewhere" later in the same step.
- Explain the reasoning behind non-obvious choices, briefly.
- Don't suggest AI-connected integrations for my tools.
- No Microsoft products (VS Code, Copilot, etc.).
- Editors: `nano` for quick edits, `nvim` for anything bigger.
- Never edit my Obsidian vault without asking first.

# Private context

Employer, the machines table (hosts, IPs, roles) and network details are in a private file,
imported here. It comes from the `private` repo (`claude` package); if it's missing, ask.

@~/.claude/private.md

# Conventions (all machines)

- Config lives in git, not hand-edited on hosts:
  - If Ansible manages it → `lab` repo.
  - If it lives in my home directory → `dotfiles` repo (~/git/dotfiles, GNU Stow, target ~, --no-folding, per-host `host-<name>` packages).
- Never put real passwords, tokens or keys in any repo. Secrets go in ansible-vault (`lab`) only.
- Identifying details (names, employer, network layout, account IDs, domain) go in the `private` repo, never in `dotfiles`. Treat every `dotfiles` commit as public.
- Don't edit ~/.bashrc. Shell config goes in ~/.bashrc.d (desk). On the macbook it's ~/.zshrc (dotfiles `host-macbook`).
- This file is shared: it lives in the dotfiles `claude` package, stowed on desk and the macbook. Edit it once, commit, pull on the other machine. Its private half (`~/.claude/private.md`) works the same way in the `private` repo.
- Fedora installs: prefer dnf-managed repos over curl|sh. Any COPR repo gets `includepkgs=` limited to the one intended package.
- Container data lives in `/srv/containers/<name>`. Images are pinned to versions (digest-pinned when there's no usable tag), not `:latest`, with a few deliberate exceptions.
- containerd's root is `/srv/containerd` on nuc, pi4 and techtop (`root` in `/etc/containerd/config.toml`; their /var partitions are small). Docker's own root stays `/var/lib/docker` everywhere, so named volumes are in `/var/lib/docker/volumes`. deck is not relocated.
- Git: commits use the name "Richard" with a noreply address (git config `useConfigOnly`). Never set or use my legal name.
- Git: no `Co-Authored-By` (or any other AI) trailers in commit messages. AI use is disclosed in the dotfiles README instead.
- Don't commit or push unless I ask.
