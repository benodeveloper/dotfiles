function '?' --description 'Browse installed packages (Arch) or show tldr pages'
    if test (count $argv) -eq 0
        if not type -q expac; or not type -q fzf
            echo "'?' without arguments needs expac and fzf (Arch Linux)." >&2
            return 1
        end
        expac -Q '%n\t%d' |
            fzf \
                --delimiter='\t' \
                --with-nth=1,2 \
                --prompt='Installed packages > ' \
                --preview='pacman -Qi (string split \t -- {})[1]' \
                --preview-window=right:60%:wrap |
            string split \t |
            head -n 1
    else if type -q tldr
        tldr $argv
    else
        echo "tldr is not installed" >&2
        return 1
    end
end
