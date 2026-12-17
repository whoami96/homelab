# Read-only policy for Talos K8s cluster (External Secrets Operator / Pods)

# Read access to cluster secrets
path "secret/data/personal/homelab-k8s-talos/*" {
  capabilities = ["read"]
}

# List and read metadata for cluster secrets
path "secret/metadata/personal/homelab-k8s-talos/*" {
  capabilities = ["list", "read"]
}

# Read access to common infrastructure secrets (e.g. DNS tokens, CA certs)
path "secret/data/personal/infra-common/*" {
  capabilities = ["read"]
}

path "secret/metadata/personal/infra-common/*" {
  capabilities = ["list", "read"]
}
