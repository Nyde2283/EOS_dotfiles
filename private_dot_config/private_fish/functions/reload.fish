function reload
    if status is-interactive
        oh-my-posh init fish --config "~/.config/.assets/unicorn.omp.json" | source
    end
end
