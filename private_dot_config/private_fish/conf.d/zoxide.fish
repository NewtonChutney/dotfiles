# if status is-interactive
#     if command -v zoxide &> /dev/null
#         zoxide init fish | source
#     end
# end
if status is-interactive
    if command -v zoxide &> /dev/null
        functions cd | string replace --regex -- '^function cd\s' 'function __zoxide_cd_internal ' | source
        zoxide init fish | source

        # Create a custom cd function that wraps zoxide
        function cd --wraps=z --wraps=__zoxide_z --description 'alias cd=__zoxide_z'
            __zoxide_z $argv
        end
    end
end
