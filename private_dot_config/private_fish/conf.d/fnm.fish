if status is-interactive
    if command -v fnm &> /dev/null
        fnm env --use-on-cd --shell fish | source
        fnm completions --shell fish | source
    end
end
