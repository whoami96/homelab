resource "vault_policy" "admin" {
  name   = "admin"
  policy = file("${path.module}/policies/admin.hcl")
}

resource "vault_policy" "k8s_talos_reader" {
  name   = "k8s-talos-reader"
  policy = file("${path.module}/policies/k8s-talos-reader.hcl")
}

resource "vault_policy" "podman_nexus_reader" {
  name   = "podman-nexus-reader"
  policy = file("${path.module}/policies/podman-nexus-reader.hcl")
}

resource "vault_policy" "developer" {
  name   = "developer"
  policy = file("${path.module}/policies/developer.hcl")
}
