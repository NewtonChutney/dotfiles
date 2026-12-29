if status is-interactive
    if command -v pixi &> /dev/null
        pixi completion --shell fish | source
    end
end
