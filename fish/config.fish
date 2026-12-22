set -g fish_greeting ""
fastfetch
starship init fish | source
function clear
    command clear
    fastfetch
end
