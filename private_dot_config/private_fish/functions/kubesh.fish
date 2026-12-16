function kubesh --wraps='kubectl exec -it $(kubectl get pods --no-headers | fzf | awk "{print \\$1}") -- /bin/sh' --description 'alias kubesh=kubectl exec -it $(kubectl get pods --no-headers | fzf | awk "{print \\$1}") -- /bin/sh'
    kubectl exec -it $(kubectl get pods --no-headers | fzf | awk "{print \$1}") -- /bin/sh $argv
end
