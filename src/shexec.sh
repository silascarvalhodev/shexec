#!/bin/sh

SCRIPT="$1"
shift

DESC=""
USAGE="Usage: $SCRIPT"
PARAMS=""
ARGS_REQUIRED=""
ARGS_OPTIONAL=""

while IFS= read -r line; do
    case "$line" in
        "## desc:"*)
            DESC="${line##"## desc: "}"
            ;;
        "## arg:"*)
            arg_def="${line##"## arg: "}"
            PARAMS="${PARAMS}${arg_def}\n"
            param_name=$(echo "$arg_def" | awk '{print $1}')
            if echo "$arg_def" | grep -qi "(required)"; then
                ARGS_REQUIRED="$ARGS_REQUIRED $param_name"
                USAGE="$USAGE $param_name"
            else
                ARGS_OPTIONAL="$ARGS_OPTIONAL $param_name"
                USAGE="$USAGE [$param_name]"
            fi
            ;;
    esac
done < "$SCRIPT"

for arg in "$@"; do
    if [ "$arg" = "--help" ] || [ "$arg" = "-h" ]; then
        echo "$USAGE"
        echo "$DESC"
        echo
        echo "Arguments:"
        printf "%b" "$PARAMS"
        exit 0
    fi
done

missing=""
for required in $ARGS_REQUIRED; do
    found=false
    for arg in "$@"; do
        case "$arg" in
            "$required" | "$required="*)
                found=true
                ;;
        esac
    done
    if [ "$found" = false ]; then
        missing="$missing $required"
    fi
done

if [ -n "$missing" ]; then
    echo "Error: missing required params:$missing"
    echo "$USAGE"
    exit 1
fi

for arg in "$@"; do
    case "$arg" in
        -*)
            valid=false
            for known in $ARGS_REQUIRED $ARGS_OPTIONAL; do
                [ "$arg" = "$known" ] && valid=true
                case "$arg" in "$known="*) valid=true ;; esac
            done
            if [ "$valid" = false ]; then
                echo "Error: unknow argument '$arg'"
                echo "$USAGE"
                exit 1
            fi
            ;;
    esac
done

sh "$SCRIPT" "$@"