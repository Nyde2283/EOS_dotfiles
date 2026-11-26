function op
    for arg in $argv
        nohup xdg-open $arg > /dev/null 2>&1 &
    end
end
