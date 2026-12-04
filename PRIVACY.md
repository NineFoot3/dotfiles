# Privacy

How this repo stays safe to publish. Every commit here is written as if it were public:
files, paths, commit messages and author info.

## Not in the repo

- Secrets of any kind (they live in ansible-vault in my `lab` repo)
- Identifying details (names, network layout, account IDs): in a separate `private` repo
- `~/.local/state/noctalia/`: machine-local state. `settings.toml` in it holds a Wallhaven API key

## History

The repo's history starts at a clean "fresh start" commit; older history is archived
privately. The pre-push hook pins that commit (`.githooks/public-root`), so the old history
can't be pushed anywhere by accident.

## The private repo

Identifying details that aren't secrets live in a separate private repo with the same Stow
layout. Its `git` package provides `~/.config/git/private-strings`, the list of strings the
hooks block on:

    git clone git:richard/private.git ~/git/private
    cd ~/git/private && git config core.hooksPath .githooks && stow git

## Hooks

Enabled per clone with `git config core.hooksPath .githooks` (see the README).

| Hook | Blocks |
|------|--------|
| `pre-commit` | Secrets (gitleaks), and any listed string in the staged files or their paths. If the list is missing, it warns and skips that check. |
| `pre-push` | For every remote: anything but `main` → `main`; any history that doesn't start at the pinned fresh-start commit; any new commit that fails gitleaks or the list (contents, paths, author, messages). If gitleaks, the list or the pinned root is missing, it blocks. |

Every remote gets the same checks, my own Forgejo included: if a push is safe for one, it's
safe for GitHub. Both hooks fail closed: if a check can't run, the commit or push is blocked.
Matches are printed masked as `***`. `--no-verify` skips everything.

The hooks need `gitleaks` (macOS: `brew install gitleaks`; Fedora: installed by my Ansible
setup).

## Who can push

Only two machines push, and both have the private-strings list. Every other machine has a
read-only deploy key on the server, so it can pull but not push, even with `--no-verify`.
On the server, `main` is protected against force-pushes (admins included), so published
history can't be rewritten.

## Testing

After **any** hook change, run its test suite before committing. Both run in a throwaway
clone and never touch this repo or a real remote:

    sh .githooks/test-pre-commit.sh
    sh .githooks/test-pre-push.sh
