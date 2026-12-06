function pray --description 'Show prayer times (set PRAY_CITY / PRAY_COUNTRY)'
    set -l city $PRAY_CITY
    set -l country $PRAY_COUNTRY
    # Calculation method, see https://aladhan.com/calculation-methods
    set -l method 3
    set -q PRAY_METHOD; and set method $PRAY_METHOD
    set -l arg today

    # Parse arguments
    while test (count $argv) -gt 0
        switch $argv[1]
            case --city
                if test (count $argv) -lt 2
                    echo "Usage: pray [today|tomorrow|YYYY-MM-DD] [--city CITY] [--country CODE]"
                    return 2
                end
                set city $argv[2]
                set argv $argv[3..]
                continue

            case --country
                if test (count $argv) -lt 2
                    echo "Usage: pray [today|tomorrow|YYYY-MM-DD] [--city CITY] [--country CODE]"
                    return 2
                end
                set country $argv[2]
                set argv $argv[3..]
                continue

            case today tomorrow
                set arg $argv[1]

            case --help -h
                echo "Usage: pray [today|tomorrow|YYYY-MM-DD] [--city CITY] [--country CODE]"
                return 0

            case '*'
                set arg $argv[1]
        end

        set argv $argv[2..]
    end

    if test -z "$city"; or test -z "$country"
        echo "Set PRAY_CITY and PRAY_COUNTRY (e.g. in config.local.fish), or pass --city and --country." >&2
        return 2
    end

    # Convert requested date to DD-MM-YYYY
    switch $arg
        case today
            set date_arg (date +%d-%m-%Y)

        case tomorrow
            # GNU date (Linux), then BSD date (macOS)
            set date_arg (date -d tomorrow +%d-%m-%Y 2>/dev/null)

            if test $status -ne 0
                set date_arg (date -v+1d +%d-%m-%Y)
            end

        case '*'
            # Accept YYYY-MM-DD
            if not string match -rq '^\d{4}-\d{2}-\d{2}$' -- $arg
                echo "Invalid date: $arg"
                echo "Expected today, tomorrow, or YYYY-MM-DD"
                return 2
            end

            set date_arg (date -d $arg +%d-%m-%Y 2>/dev/null)

            if test $status -ne 0
                set date_arg (date -j -f "%Y-%m-%d" $arg +%d-%m-%Y 2>/dev/null)
            end

            if test -z "$date_arg"
                echo "Invalid date: $arg"
                return 2
            end
    end

    set -l response (curl -fsSG \
        "https://api.aladhan.com/v1/timingsByCity/$date_arg" \
        --data-urlencode "city=$city" \
        --data-urlencode "country=$country" \
        --data-urlencode "method=$method")

    if test $status -ne 0
        echo "Could not fetch prayer times. Check your connection."
        return 1
    end

    if test (echo $response | jq -r '.code') != 200
        echo "The prayer-times API returned an error."
        return 1
    end

    echo $response | jq -r '
        .data as $d |
        "Prayer times for \($d.date.readable)",
        "Location: \($d.meta.timezone // "local time")",
        "",
        "Fajr     \($d.timings.Fajr)",
        "Sunrise  \($d.timings.Sunrise)",
        "Dhuhr    \($d.timings.Dhuhr)",
        "Asr      \($d.timings.Asr)",
        "Maghrib  \($d.timings.Maghrib)",
        "Isha     \($d.timings.Isha)"
    '
end
