function vault-login
    set -gx VAULT_ADDR "https://vault.hpc.nyu.edu"
    command vault login -method=oidc username=syed
end
