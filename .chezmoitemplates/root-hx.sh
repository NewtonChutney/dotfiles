{{ if has "pi" .roles -}}
#!/bin/sh
# Install/update root's helix config. run_onchange: re-runs whenever the
# embedded configs change, so root's hx always mirrors the user's.
set -eu
install -d /root/.config/helix
cat > /root/.config/helix/config.toml <<'HXEOF'
{{ template "helix-config.toml" . -}}
HXEOF
cat > /root/.config/helix/languages.toml <<'LGEOF'
{{ template "helix-languages.toml" . -}}
LGEOF
install -m 755 "{{ .chezmoi.sourceDir }}/root_/root/.config/helix/yazi-picker.sh" \
    /root/.config/helix/yazi-picker.sh
echo "root helix config installed"
{{ end -}}
