# Workstation and developer access policy for project management

# Full access to personal projects
path "secret/data/personal/*" {
  capabilities = ["create", "read", "update", "delete", "list"]
}

path "secret/metadata/personal/*" {
  capabilities = ["list", "read", "delete"]
}

# Full access to open-source projects
path "secret/data/open-source/*" {
  capabilities = ["create", "read", "update", "delete", "list"]
}

path "secret/metadata/open-source/*" {
  capabilities = ["list", "read", "delete"]
}
