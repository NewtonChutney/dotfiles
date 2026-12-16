if status is-interactive
    # ${UserConfigDir}/fish/config.fish
    # set -Ux CARAPACE_BRIDGES 'zsh,fish,bash,inshellisense' # optional
    if command -v carapace >/dev/null 2>&1
        carapace _carapace | source
    end
end
