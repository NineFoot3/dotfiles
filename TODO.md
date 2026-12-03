# TODO

Ideas for the dotfiles setup. Not a Stow package, so nothing here gets linked.

## Stow setup

- [ ] **Per-host package list in the README**, e.g. macbook:
  `claude git ssh starship nvim host-macbook`, so rebuilding a host is a checklist.

## macbook (outside Stow)

- [ ] **macOS settings script.** Put `extras/macos-defaults.sh` with the `defaults write`
  lines for key repeat, Dock, Finder and screenshot location, so a reinstall doesn't
  lose them. Also restore Touch ID for sudo (done by hand 2026-11-18; lives in `/etc`,
  so Stow can't manage it):
  `sed 's/^#auth/auth/' /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local`
- [ ] **Clean up old configs** in `~/.config`: iterm2, zed, flameshot, tigervnc, micro.
  Pick one of kitty or alacritty.
- [ ] **SSH key.** When the macbook's RSA key (2025) is rotated, replace it with ed25519.
