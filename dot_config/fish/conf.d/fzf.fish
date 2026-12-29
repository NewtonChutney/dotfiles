if status is-interactive
    if command -v fzf &> /dev/null
        fzf --fish | source
    end
end
