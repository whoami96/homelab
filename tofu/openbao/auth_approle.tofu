# AppRole authentication backend (for Podman containers, scripts, and CI runners)
resource "vault_auth_backend" "approle" {
  type        = "approle"
  description = "AppRole authentication for machines and automated services"
}

# Role for the nexus host (Podman)
resource "vault_approle_auth_backend_role" "podman_nexus" {
  backend        = vault_auth_backend.approle.path
  role_name      = "podman-nexus"
  token_policies = [vault_policy.podman_nexus_reader.name]

  # Token valid for 1h, renewable up to 24h
  token_ttl     = 3600
  token_max_ttl = 86400

  # Reusable secret ID with no expiration
  secret_id_num_uses = 0
  secret_id_ttl      = 0
}

output "podman_nexus_role_id" {
  description = "Role ID for podman-nexus role"
  value       = vault_approle_auth_backend_role.podman_nexus.role_id
}
