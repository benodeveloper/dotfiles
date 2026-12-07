function rm --description 'rm that asks for confirmation in interactive shells'
    # Scripts, plugins and pipelines get the plain command, so they never block
    # on a prompt. `rm` without operands or with --help/--version also skips it.
    if not status is-interactive; or not isatty stdin; or test (count $argv) -eq 0
        command rm $argv
        return
    end
    if contains -- --help $argv; or contains -- --version $argv
        command rm $argv
        return
    end

    echo "About to delete: $argv"
    read -l -P 'Proceed with deletion? [y/N] ' confirm

    switch $confirm
        case y Y yes
            command rm $argv
        case '*'
            echo 'Deletion aborted.'
            return 1
    end
end
