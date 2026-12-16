if status is-interactive
    if command -v kubectl &> /dev/null
        kubectl completion fish | source
    end
end
