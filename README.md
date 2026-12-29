# dotfiles

chezmoi-managed configs. Single `main` branch, additive roles instead of
per-device branches.

## Fresh machine (interactive)

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- -b "$HOME/.local/bin" init --apply <repo-url>
# multichoice prompt: shell / tools / pi / kde (or individual: shell.fish, tools.hx, ...)
```

## Unattended (e.g. Pi firstboot)

Pre-seed the role, then init:

```sh
mkdir -p ~/.config/chezmoi
cat > ~/.config/chezmoi/chezmoi.toml <<'EOF'
[data]
roles = ["shell", "tools", "pi", "kde"]
EOF
~/.local/bin/chezmoi init --apply <repo-url>
```

## Roles

Nested roles: select a parent = all descendants. Hand-edit chezmoi.toml for any level.

| role | children | packages | configs |
|---|---|---|---|
| shell | shell.fish, shell.starship, shell.ripgrep, shell.fd, shell.fzf, shell.zoxide, shell.htop | fish, starship*, rg, fd, fzf, zoxide, htop | fish/, starship.toml |
| tools | tools.hx, tools.lazygit, tools.yazi, tools.zellij | helix, lazygit, yazi*, zellij* | helix/ (user + root), yazi/, zellij/ |
| pi | pi.git, pi.curl, pi.tailscale | git, curl, tailscale | tailscale sysctl/cert, pwm-fan (Pi hardware) |
| kde | kde.plasma | — (KDE Plasma built-ins) | kde-settings: per-key KDE customizations (kwin, shortcuts, window rules), interactive y/N apply; kbmouse: Meta+Alt+1-9 right-clicks taskbar icon N (9 = last if fewer), KWin script + DBus daemon + uinput |
| sync | sync.onedrive | onedrive | powersaver guard: systemd user units that pause onedrive.service while the PPD profile is power-saver |

Role membership is defined in `.chezmoitemplates/roles.gotmpl` (single source of truth; edit there, not in each script).

\* starship: upstream install (not in Fedora repos); yazi: dnf or upstream .deb; zellij: upstream tarball.

Legacy role names (base, editors, dev, pi, kde-dev) still work — they map onto the groups above.

## Pushing changes back

```sh
chezmoi edit ~/.config/helix/config.toml   # edit the managed copy
chezmoi re-add                             # pick up out-of-band changes
chezmoi git -- commit -am "helix: tweak" && chezmoi git -- push
```

## Secrets

Secret paths are listed in `.chezmoiignore` and are never added. To carry a
secret deliberately: `chezmoi add --encrypt <file>` (age).
