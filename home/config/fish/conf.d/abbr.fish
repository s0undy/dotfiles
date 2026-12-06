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

# kubectl itself is per-directory (mise), so these are always defined.
abbr k kubectl
abbr kg kubectl get
abbr kgp kubectl get pods
abbr kgpa kubectl get pods -A
abbr kgn kubectl get nodes -o wide
abbr kd kubectl describe
abbr kdp kubectl describe pod
abbr kl kubectl logs -f
abbr kev kubectl get events --sort-by=.lastTimestamp
abbr ktp kubectl top pods
abbr kns kubectl config set-context --current --namespace
abbr --set-cursor kex 'kubectl exec -it % -- sh'

# flux is also per-directory (mise).
abbr f flux
abbr fga flux get all -A
abbr fgk flux get ks -A
abbr fgh flux get hr -A
abbr fgs flux get sources all -A
abbr fle flux logs -A --level=error
abbr --set-cursor frk 'flux reconcile ks % --with-source'
abbr --set-cursor frh 'flux reconcile hr % --with-source'
