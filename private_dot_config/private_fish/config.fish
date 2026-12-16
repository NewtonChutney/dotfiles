if status is-interactive
    # Fix ctrl+right: accept one word from autosuggestion, not whole token
    # Default preset is forward-token (entire argument); forward-word does word-wise autosuggest accept
    # bind ctrl-right forward-word
    # bind ctrl-left backward-word

    # bind ctrl-h backward-kill-word
    # bind alt-backspace backward-kill-word
{{/* portable PATH: local + cargo bins */ -}}
test -d $HOME/.local/bin; and fish_add_path $HOME/.local/bin
test -d $HOME/.cargo/bin; and fish_add_path $HOME/.cargo/bin
# Added by LM Studio CLI (lms) — only on machines that have it
test -d /home/nmucheli/.lmstudio/bin; and fish_add_path /home/nmucheli/.lmstudio/bin
# End of LM Studio CLI section

set -gx EDITOR hx

# >>> vscode python
# version: 0.1.1
if not set -q VSCODE_PYTHON_AUTOACTIVATE_GUARD
    set -gx VSCODE_PYTHON_AUTOACTIVATE_GUARD 1
    if test "$TERM_PROGRAM" = vscode; and set -q VSCODE_PYTHON_FISH_ACTIVATE
        eval $VSCODE_PYTHON_FISH_ACTIVATE
    end
end
# <<< vscode python
