if status is-interactive
    if command -v zellij &> /dev/null
        zellij setup --generate-completion fish | source
    end
end
