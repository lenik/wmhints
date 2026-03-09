_wmhints()
{
    local cur prev opts decos
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"

    opts="-w --window -s --set -c --clear -t --toggle -f --force -q --quiet -v --verbose --version"
    decos="border decorations menu minimize maximize resizeh title"

    case "${prev}" in
        -w|--window)
            # Do not try to guess window ids; just fall back to default filename completion.
            return 0
            ;;
    esac

    if [[ "${cur}" == -* ]]; then
        COMPREPLY=( $(compgen -W "${opts}" -- "${cur}") )
        return 0
    fi

    COMPREPLY=( $(compgen -W "${decos}" -- "${cur}") )
    return 0
}

complete -F _wmhints wmhints

