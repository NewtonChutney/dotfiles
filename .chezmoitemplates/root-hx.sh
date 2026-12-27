{{/* Root's helix config installer. run_onchange: re-runs whenever the
      embedded configs change, so root's hx always mirrors the user's.
      chezmoi runs this as the invoking user; sudo for the root writes. */ -}}
{{ $active := includeTemplate "roles.gotmpl" . | fromJson -}}
{{ if hasKey $active "tools.hx" -}}
#!/bin/sh
set -eu
if [ "$(id -u)" -eq 0 ]; then
    SUDO=""
else
    SUDO="sudo"
fi
$SUDO install -d -m 700 /root/.config/helix
$SUDO sh -c 'cat > /root/.config/helix/config.toml' <<'HXEOF'
{{ template "helix-config.toml" (dict "rootTheme" true) -}}
HXEOF
$SUDO sh -c 'cat > /root/.config/helix/languages.toml' <<'LGEOF'
{{ template "helix-languages.toml" . -}}
LGEOF
echo "root helix config installed"
{{ end -}}
