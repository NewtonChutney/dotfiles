if status is-interactive
    # Commands to run in interactive sessions can go here
    if command -v toolbox &>/dev/null
        toolbox completion fish | source
    end
end
