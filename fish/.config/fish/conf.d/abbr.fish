# General
abbr -a c  cargo
abbr -a e  nvim
abbr -a ec 'nvim .'
abbr -a m  make
abbr -a g  git
abbr -a fsc 'source ~/.config/fish/config.fish'

# Git
abbr -a gs  'git status'
abbr -a gc  'git checkout'
abbr -a gcm 'git commit -m '
abbr -a gp  'git push'
abbr -a ga  'git add .'
abbr -a gap 'git add -p'
abbr -a gah 'git stash; and git pull --rebase; and git stash pop'

# Development
abbr -a vimdiff 'nvim -d'
abbr -a ct      'cargo t'

# Eza / LS
if command -v eza > /dev/null
    abbr -a l    'eza'
    abbr -a ls   'eza -la'
    abbr -a ll   'eza -l'
    abbr -a lc   'eza --icons'
    abbr -a lsc  'eza -la --icons'
else
    abbr -a l    'ls'
    abbr -a ll   'ls -l'
    abbr -a lll  'ls -la'
end
