if status is-interactive
    # starship init fish | source
    starship init fish --print-full-init | sed 's/"$(commandline)"/(commandline | string collect)/' | source
end
