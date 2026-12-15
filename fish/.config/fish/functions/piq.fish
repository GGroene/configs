function piq --description 'Quick one-shot pi question in precise mode: piq [@file ...] "question"'
    # Precise mode (thinking off, temperature 0.5); not saved as a session.
    # @file puts the whole file into the prompt; best under ~100 KB of text.
    # For bigger files or PDFs/Word: piq "summarize big.pdf in 5 bullets" (pi uses the summarize skill).
    if test (count $argv) -eq 0
        echo 'usage: piq [@file ...] "question"' >&2
        return 1
    end
    pi -p --no-session --thinking off $argv
end
