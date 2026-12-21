function hfrun --description 'Run a command with HF_TOKEN from pass'
    if not set -q argv[1]
        echo 'usage: hfrun <command> [args...]' >&2
        return 2
    end

    set -l entry (PASSWORD_STORE_GPG_OPTS="$PASSWORD_STORE_GPG_OPTS --pinentry-mode=loopback" command pass show huggingface/token)
    or return 1
    if not string match -qr '^hf_[[:alnum:]]+$' -- "$entry[1]"
        echo 'Expected a Hugging Face token on the first line of huggingface/token.' >&2
        return 1
    end

    set -lx HF_TOKEN "$entry[1]"
    command $argv
end
