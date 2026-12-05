type -q bat; and abbr cat bat
type -q lsd; and abbr ls lsd
type -q just; and abbr j just
type -q mise; and abbr ms mise
type -q doggo; and abbr dig doggo
if type -q git
    abbr --command git co checkout
    abbr --command git pl pull --rebase --autostash
    abbr --command git pf push --force-with-lease
end
