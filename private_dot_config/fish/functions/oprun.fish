function oprun --description 'Run a command with the 1Password references in ~/.env resolved'
    if test (count $argv) -eq 0
        echo 'usage: oprun <command> [args...]' >&2
        return 2
    end
    # --no-masking keeps stdout a TTY, which interactive agents need.
    op run --env-file "$HOME/.env" --no-masking -- $argv
end
