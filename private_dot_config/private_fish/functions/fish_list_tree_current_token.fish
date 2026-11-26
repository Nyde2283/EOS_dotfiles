function fish_list_tree_current_token
    set -l val "$(commandline -t | string replace -r '^~' "$HOME")"
    set -l cmd
    if test -d $val
        set cmd lt $val
    else
        set -l dir (dirname -- $val)
        if test $dir != . -a -d $dir
            set cmd lt $dir
        else
            set cmd lt
        end
    end
    __fish_echo $cmd
end
