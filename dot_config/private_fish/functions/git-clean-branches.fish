function git-clean-branches --description "Delete merged local branches whose upstream is gone"
    git fetch --all --prune
    or return

    for branch in (git for-each-ref --format='%(refname:short) %(upstream:track)' refs/heads/ \
            | string match -r '^\S+ \[gone\]$' \
            | string replace -r ' \[gone\]$' '')
        git branch -d -- $branch
    end
end
