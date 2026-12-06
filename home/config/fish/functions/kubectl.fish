# kubecolor runs the kubectl binary from PATH, so this function never recurses.
function kubectl --description 'kubectl, colorized by kubecolor when installed'
    if type -q kubecolor
        command kubecolor $argv
    else
        command kubectl $argv
    end
end
