function say --description 'Text to speech with piper (set PIPER_MODEL_EN / PIPER_MODEL_DE)'
    if not type -q piper-tts; or not type -q aplay
        echo "say needs piper-tts and aplay" >&2
        return 1
    end

    set -l model "$PIPER_MODEL_EN"

    if test "$argv[1]" = "-de"
        set model "$PIPER_MODEL_DE"
        set -e argv[1]
    else if test "$argv[1]" = "-en"
        set -e argv[1]
    end

    if test (count $argv) -eq 0
        echo "usage: say [-en|-de] <text>" >&2
        return 1
    end

    if test -z "$model"
        echo "Error: model path is empty; set PIPER_MODEL_EN / PIPER_MODEL_DE in config.local.fish" >&2
        return 1
    end

    string join ' ' -- $argv |
        piper-tts -m "$model" --output-raw |
        aplay -t raw -f S16_LE -r 22050 -c 1
end
