if status is-interactive
    if command -v oc &> /dev/null
        oc completion fish | source
    end
end
