abbr -a c cargo
abbr -a e nvim
abbr -a m make
abbr -a o xdg-open # make this not working on wsl
abbr -a g git
abbr -a gs 'git status'
abbr -a gc 'git checkout'
abbr -a gcm 'git commit -m '
abbr -a gp 'git push'


abbr -a ga 'git add .'
abbr -a gap 'git add -p'
abbr -a vimdiff 'nvim -d'
abbr -a ct 'cargo t'
abbr -a fsc 'source ~/.config/fish/config.fish'
abbr -a gah 'git stash; and git pull --rebase; and git stash pop'
if status is-interactive
    # Commands to run in interactive sessions can go here
end

if command -v eza > /dev/null
	abbr -a l 'eza'
	abbr -a ls 'eza -la'
	abbr -a ll 'eza -l'
	abbr -a lll 'eza -la'
else
	abbr -a l 'ls'
	abbr -a ll 'ls -l'
	abbr -a lll 'ls -la'
end
