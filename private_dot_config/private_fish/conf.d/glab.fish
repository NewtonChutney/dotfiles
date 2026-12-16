if status is-interactive
    # Commands to run in interactive sessions can go here
    if command -v glab &>/dev/null
        glab completion -s fish | source
    end
end
