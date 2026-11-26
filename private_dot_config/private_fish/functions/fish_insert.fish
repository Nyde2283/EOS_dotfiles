function fish_insert
    set -l val (fd . ~ -H --type f | fzf -e --preview '$HOME/.config/.assets/scripts/fzf-preview {}')
    commandline -i $val
end
