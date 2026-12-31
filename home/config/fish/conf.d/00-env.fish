set -gx VISUAL nano
set -gx EDITOR nano
set -gx GOPATH $HOME/.go
set -gx PY_COLORS true
set -gx STALWART_URL https://mail.josefssonit.se
status is-interactive; and set -gx GPG_TTY (tty)
set -gx LANG en_US.utf-8

fish_add_path --global "$HOME/.local/bin"
fish_add_path --global "$HOME/.cargo/bin"
fish_add_path --global "$HOME/.go/bin"

test -S "$XDG_RUNTIME_DIR/openssh_agent"; and set -gx SSH_AUTH_SOCK "$XDG_RUNTIME_DIR/openssh_agent"
