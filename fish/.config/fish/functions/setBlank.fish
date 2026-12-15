function setBlank --description 'Set X screen blanking timeout to N seconds (0 = off)'
    if test (count $argv) -ne 1; or not string match -qr '^[0-9]+$' -- $argv[1]
        echo "usage: setBlank N   (seconds, 0 disables blanking)" >&2
        return 1
    end

    if test $argv[1] -eq 0
        xset s off
        xset s noblank
    else
        xset s $argv[1] $argv[1]
        xset s blank
    end

    xset q | grep -A2 'Screen Saver'
end
