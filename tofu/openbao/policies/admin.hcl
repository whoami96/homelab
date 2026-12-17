# Full administrative access to secrets and configuration
path "*" {
  capabilities = ["create", "read", "update", "delete", "list", "sudo"]
}
