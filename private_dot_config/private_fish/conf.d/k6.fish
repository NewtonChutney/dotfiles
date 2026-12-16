if status is-interactive
    if command -v k6 &> /dev/null
        k6 completion fish | source
    end
end
