variable "openbao_address" {
  type        = string
  description = "OpenBao server URL"
  default     = "https://bao.homelab.example.com"
}

variable "talos_k8s_api_host" {
  type        = string
  description = "Talos Kubernetes API server host and port"
  default     = "https://10.0.0.250:6443"
}

variable "talos_k8s_ca_cert" {
  type        = string
  description = "Kubernetes cluster CA certificate (PEM)"
  default     = <<-EOT
-----BEGIN CERTIFICATE-----
MIIBiTCCATCgAwIBAgIRAO2t2NNmdRavGI/+j6y72aEwCgYIKoZIzj0EAwIwFTET
MBEGA1UEChMKa3ViZXJuZXRlczAeFw0yNjExMDkxMjA5MDJaFw0zNjExMDYxMjA5
MDJaMBUxEzARBgNVBAoTCmt1YmVybmV0ZXMwWTATBgcqhkjOPQIBBggqhkjOPQMB
BwNCAARJWla0L+ByA/zE9XRhbzThF0q+DgwOvcsPGfY7iWs+JAgEOZYGPqQkRDag
O+Iuuochoz1QG3U+ngXIYWKEwoYEo2EwXzAOBgNVHQ8BAf8EBAMCAoQwHQYDVR0l
BBYwFAYIKwYBBQUHAwEGCCsGAQUFBwMCMA8GA1UdEwEB/wQFMAMBAf8wHQYDVR0O
BBYEFICPdBpKdeRMfFZpcICUtGE6niCJMAoGCCqGSM49BAMCA0cAMEQCICAG9OTW
aAafJPQKwxdvCKbMpK49rfrJUMRnEgkzE4K2AiB+db+9TRQRrDJDN6A0HT2FRxQE
cfeO9uv27U1/ziG9HA==
-----END CERTIFICATE-----
EOT
}
