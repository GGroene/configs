function pisum --description 'Summarize a document with local Gemma, no agent: pisum <file> ["format/length/focus"] [-o out.md]'
    # Works on any size; PDF, Word, HTML, EPUB, Markdown, text.
    # Big files take minutes (~30 s per 6K-token part). Part notes are cached,
    # so asking again about the same file with other instructions is fast.
    if test (count $argv) -eq 0
        echo 'usage: pisum <file> ["format, length, focus"] [-o out.md]' >&2
        return 1
    end
    set -l file $argv[1]
    set -l rest $argv[2..-1]
    if test (count $rest) -ge 1; and not string match -q -- '-*' $rest[1]
        python3 -I ~/.pi/agent/skills/summarize/scripts/summarize.py $file -i $rest[1] $rest[2..-1]
    else
        python3 -I ~/.pi/agent/skills/summarize/scripts/summarize.py $file $rest
    end
end
