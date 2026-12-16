function fan --description 'ThinkPad fan: fan [auto|full|0-7|status]'
    set -l cmd $argv[1]
    switch "$cmd"
        case auto
            echo 'level auto' | sudo tee /proc/acpi/ibm/fan >/dev/null
        case full
            echo 'level full-speed' | sudo tee /proc/acpi/ibm/fan >/dev/null
        case status ''
            cat /proc/acpi/ibm/fan
            return 0
        case 0 1 2 3 4 5 6 7
            echo "level $cmd" | sudo tee /proc/acpi/ibm/fan >/dev/null
        case '*'
            echo "usage: fan [auto|full|0-7|status]" >&2
            return 1
    end
    cat /proc/acpi/ibm/fan
end
