function lookup --description 'Dictionary lookup (like macOS Look Up)'
    argparse 'l/lang=' 'r/refresh' -- $argv; or return 1
    set -q _flag_lang; or set _flag_lang en

    if test (count $argv) -eq 0
        set argv (wl-paste -p 2>/dev/null; or xclip -o 2>/dev/null)
    end
    if test (count $argv) -eq 0
        echo "usage: lookup [-l lang] [-r] <word or phrase>" >&2
        return 1
    end

    set -l word (string join ' ' -- $argv)
    set -l key (string lower -- $word)
    set -l ua 'lookup-cli/1.0 (personal use)'
    set -l curl_opts -sf --retry 3 --retry-all-errors --retry-delay 1 --max-time 10 -A $ua

    # cache
    set -l cdir ~/.cache/lookup
    mkdir -p $cdir
    set -l cfile $cdir/$_flag_lang-(string replace -ra '[^\w-]' '_' -- $word).txt
    if not set -q _flag_refresh; and test -s $cfile
        cat $cfile
        return 0
    end

    set -l out

    # 1) dictionaryapi.dev (single words only)
    if not string match -q '* *' -- $key
        set -l enc (string escape --style=url -- $key)
        set -l json (curl $curl_opts "https://api.dictionaryapi.dev/api/v2/entries/$_flag_lang/$enc" | string collect)
        if test -n "$json"
            set out (echo $json | jq -r '
              .[0] as $e
              | "\u001b[1m\($e.word)\u001b[0m  \u001b[2m\($e.phonetic // "")\u001b[0m",
                ($e.meanings[] |
                  "\n\u001b[33m\(.partOfSpeech)\u001b[0m",
                  (.definitions[:3] | to_entries[] |
                    "  \(.key + 1). \(.value.definition)",
                    (if .value.example then "     \u001b[2m\"\(.value.example)\"\u001b[0m" else empty end)),
                  (if (.synonyms | length) > 0
                    then "  \u001b[36msyn:\u001b[0m \(.synonyms[:5] | join(", "))"
                    else empty end))
            ' 2>/dev/null | string collect)
        end
    end

    # 2) Wiktionary fallback (phrases, idioms, other languages)
    #    Always the English host: it holds entries for all languages, keyed by language code.
    #    Try the word as typed first (German nouns are capitalized), then lowercase.
    if test -z "$out"
        set -l cands $word
        test "$key" != "$word"; and set -a cands $key

        for cand in $cands
            set -l enc (string escape --style=url -- $cand)
            set -l json (curl $curl_opts "https://en.wiktionary.org/api/rest_v1/page/definition/$enc" | string collect)
            test -n "$json"; or continue

            set out (echo $json | jq -r --arg w $cand --arg l $_flag_lang '
              def clean:
                gsub("<[^>]*>"; "")
                | gsub("&amp;"; "&")
                | gsub("&quot;"; "\"")
                | gsub("&#39;"; "\u0027")
                | gsub("\u200e"; "")
                | sub("^ +"; "")
                | sub(" +$"; "");
              (.[$l] // empty) as $entries
              | "\u001b[1m\($w)\u001b[0m",
                ($entries[] |
                  "\n\u001b[33m\(.partOfSpeech | ascii_downcase)\u001b[0m",
                  (.definitions[:3] | to_entries[] |
                    "  \(.key + 1). \(.value.definition | clean)",
                    (if ((.value.examples // []) | length) > 0
                      then "     \u001b[2m\"\(.value.examples[0] | clean)\"\u001b[0m"
                      else empty end)))
            ' 2>/dev/null | string collect)

            test -n "$out"; and break
        end
    end

    if test -z "$out"
        echo "No definition found for '$word' (or the API is unreachable)" >&2
        return 1
    end

    printf '%s\n' $out | tee $cfile
end
