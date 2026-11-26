function lsports --argument-names port
    sudo lsof -nP -i:$port
end
