if status is-interactive
    if command -v starship >/dev/null 2>&1
        starship init fish --print-full-init | sed 's/"$(commandline)"/(commandline | string collect)/' | source
    end
end
