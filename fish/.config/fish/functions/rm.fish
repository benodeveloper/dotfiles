function rm --description 'Safe rm with confirmation'
    echo "About to delete: $argv"
    read -l -P 'Proceed with deletion? [y/N] ' confirm

    switch $confirm
        case y Y
            command rm $argv
        case '*'
            echo 'Deletion aborted.'
    end
end

