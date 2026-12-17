# Read-only policy for Podman containers on nexus host

# Read access to container secrets (Nextcloud, Gitea, Semaphore, Paperless, etc.)
path "secret/data/personal/homelab-podman/*" {
  capabilities = ["read"]
}

path "secret/metadata/personal/homelab-podman/*" {
  capabilities = ["list", "read"]
}

# Read access to common infrastructure secrets
path "secret/data/personal/infra-common/*" {
  capabilities = ["read"]
}

path "secret/metadata/personal/infra-common/*" {
  capabilities = ["list", "read"]
}
