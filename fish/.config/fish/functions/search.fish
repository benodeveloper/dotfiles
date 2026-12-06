function search --description 'Search the web from the terminal'
    set -l private false
    set -l engine duckduckgo

    # Parse options
    while test (count $argv) -gt 0
        switch $argv[1]
            case '-p' '--private'
                set private true
                set -e argv[1]

            case '-h' '--help'
                echo "Usage:"
                echo "  search [options] [engine] <query>"
                echo ""
                echo "Options:"
                echo "  -p, --private    Open in private/incognito mode"
                echo "  -h, --help       Show this help"
                echo ""
                echo "Engines:"
                echo "  duckduckgo (default)"
                echo "  google"
                echo "  brave"
                echo "  bing"
                echo "  youtube"
                echo ""
                echo "Examples:"
                echo "  search arch linux"
                echo "  search google arch linux"
                echo "  search brave linux privacy"
                echo "  search youtube fish shell tutorial"
                echo "  search --private arch linux"
                echo "  search -p youtube linux tutorial"
                return 0

            case '*'
                break
        end
    end

    if test (count $argv) -eq 0
        echo "Error: no search query specified."
        echo "Try: search --help"
        return 1
    end

    # If the first argument is a known engine, use it.
    switch $argv[1]
        case duckduckgo ddg google brave bing youtube yt
            set engine $argv[1]
            set -e argv[1]
    end

    # Make sure there's actually a query
    if test (count $argv) -eq 0
        echo "Error: no search query specified."
        return 1
    end

    # Build and URL-encode the query
    set -l query (string join ' ' -- $argv)
    set query (string escape --style=url -- $query)

    # Build search URL
    switch $engine
        case duckduckgo ddg
            set url "https://duckduckgo.com/?q=$query"

        case google
            set url "https://www.google.com/search?q=$query"

        case brave
            set url "https://search.brave.com/search?q=$query"

        case bing
            set url "https://www.bing.com/search?q=$query"

        case youtube yt
            set url "https://www.youtube.com/results?search_query=$query"

        case '*'
            echo "Unknown search engine: $engine"
            echo "Available engines: duckduckgo, google, brave, bing, youtube"
            return 1
    end

    # Pick an opener: xdg-open on Linux, open on macOS
    set -l opener xdg-open
    type -q xdg-open; or set opener open

    # Open browser
    if test $private = true
        if type -q firefox
            firefox --private-window "$url" >/dev/null 2>&1 &
        else if type -q chromium
            chromium --incognito "$url" >/dev/null 2>&1 &
        else if type -q google-chrome
            google-chrome --incognito "$url" >/dev/null 2>&1 &
        else
            echo "No supported browser found for private mode."
            echo "Opening normally instead..."
            $opener "$url" >/dev/null 2>&1 &
        end
    else
        $opener "$url" >/dev/null 2>&1 &
    end
end
