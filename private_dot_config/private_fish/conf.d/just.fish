if status is-interactive
    if command -v just &> /dev/null
        just --completions fish | source
    end
end
