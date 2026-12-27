# dotfiles

chezmoi-managed configs. Single `main` branch, additive roles instead of
per-device branches.

## Fresh machine (interactive)

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin" init --apply <repo-url>
# multichoice prompt: base / editors / dev / pi
```

## Unattended (e.g. Pi firstboot)

Pre-seed the role, then init:

```sh
mkdir -p ~/.config/chezmoi
cat > ~/.config/chezmoi/chezmoi.toml <<'EOF'
[data]
roles = ["base", "editors", "pi"]
EOF
~/.local/bin/chezmoi init --apply <repo-url>
```

## Roles

| role | packages | configs |
|---|---|---|
| base | fish, starship | fish/, starship.toml |
| editors | helix, yazi, zellij, lazygit | helix/ (user + root), yazi/, zellij/ |
| dev | rg, fd, fzf, zoxide, htop, bottom | — |
| pi | tailscale, git, curl | root hx config via run_once script |
| kde-dev | — (KDE Plasma built-ins) | kde-settings: per-key KDE customizations (kwin, shortcuts, window rules), interactive y/N apply |

## Pushing changes back

```sh
chezmoi edit ~/.config/helix/config.toml   # edit the managed copy
chezmoi re-add                             # pick up out-of-band changes
chezmoi git -- commit -am "helix: tweak" && chezmoi git -- push
```

## Secrets

Secret paths are listed in `.chezmoiignore` and are never added. To carry a
secret deliberately: `chezmoi add --encrypt <file>` (age).
