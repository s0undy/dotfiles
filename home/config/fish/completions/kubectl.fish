# kubectl is provided per directory by mise, so generate completions on demand.
command -q kubectl; and command kubectl completion fish | source
