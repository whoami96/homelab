# Kubernetes authentication backend (for Talos K8s cluster)
# Allows pods (e.g. External Secrets Operator) to authenticate using ServiceAccount JWT tokens.

resource "vault_auth_backend" "kubernetes" {
  type        = "kubernetes"
  description = "Kubernetes authentication for Talos cluster"
}

# Talos Kubernetes backend configuration
resource "vault_kubernetes_auth_backend_config" "talos" {
  backend                = vault_auth_backend.kubernetes.path
  kubernetes_host        = var.talos_k8s_api_host
  kubernetes_ca_cert     = var.talos_k8s_ca_cert
  disable_iss_validation = true
}

# Role for External Secrets Operator (or workloads in configured namespaces)
resource "vault_kubernetes_auth_backend_role" "external_secrets" {
  backend                          = vault_auth_backend.kubernetes.path
  role_name                        = "external-secrets"
  bound_service_account_names      = ["external-secrets", "default"]
  bound_service_account_namespaces = ["external-secrets", "kube-system", "argocd", "apps"]
  token_policies                   = [vault_policy.k8s_talos_reader.name]
  token_ttl                        = 3600
}
