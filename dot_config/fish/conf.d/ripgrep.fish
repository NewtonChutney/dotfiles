if status is-interactive
    if command -v rg &> /dev/null
        rg --generate complete-fish | source
    end
end
