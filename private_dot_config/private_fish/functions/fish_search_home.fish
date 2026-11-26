function fish_search_home
    set -l val (fd . ~ | fzf -e  --preview '$HOME/.config/.assets/scripts/fzf-preview {}')
    if test -d $val
        if test "$val" != ""
            cd $val
        else
            cd .
        end
    else
        set -l dir (dirname -- $val)
        cd $dir
    end
    commandline -f repaint
end
