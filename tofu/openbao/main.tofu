# Primary KV v2 secrets engine for homelab projects
resource "vault_mount" "secret" {
  path        = "secret"
  type        = "kv"
  options     = { version = "2" }
  description = "Primary homelab secrets engine (KV v2)"
}
