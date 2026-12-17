# homelab-openbao

Declarative configuration of the **OpenBao** instance (`https://bao.homelab.example.com`) for homelab projects using **OpenTofu**.

Following the **OpenBao-as-Code** pattern, this repository manages secrets engines, RBAC policies (Least Privilege), and authentication methods. Actual secret values are managed directly in OpenBao and are not stored in Git.

---

## 📁 Secrets Path Structure (KV v2)

The primary secrets engine is mounted at `secret/` (type `kv-v2` with versioning):

```text
secret/
├── personal/
│   ├── homelab-k8s-talos/
│   │   ├── cert-manager            # cloudflare_api_token, acme_email, acme_domain
│   │   ├── proxmox                 # endpoint, api_token
│   │   └── storage                 # nfs_server, nfs_path
│   ├── homelab-podman/
│   │   ├── nextcloud               # db_password, redis_password, admin_password
│   │   ├── semaphore               # mysql_password, access_key_encryption, admin_password
│   │   ├── gitea                   # runner_registration_token
│   │   ├── paperless               # secret_key, db_password, admin_password
│   │   ├── immich                  # db_password, upload_location, version
│   │   ├── hermes-agent            # discord_bot_token, openai_api_key, basic_auth
│   │   ├── minio                   # root_user, root_password, api_port, console_port
│   │   └── stirling-pdf            # admin_password
│   ├── backup-mayster/
│   │   ├── webhooks                # discord webhooks for homelab & priv-pdm
│   │   └── databases               # root dump passwords (nextcloud, semaphore, npm)
│   └── infra-common/
│       ├── proxmox                 # thinkprox api tokens (tofu, monitoring, hermiona, pbs)
│       ├── cloudflare              # api_token, acme_email, acme_domain
│       └── nas                     # omv server, nfs & smb shares, smb_user
└── open-source/
    └── ...
```

---

## 🚀 Getting Started

Make sure you are authenticated to OpenBao:

```bash
export BAO_ADDR="https://bao.homelab.example.com"
bao login
```

Initialize and apply the configuration:

```bash
tofu init
tofu plan
tofu apply
```

---

## 🔑 Managing Secrets (Examples)

### Via CLI `bao`:

```bash
# Add Cloudflare API token (for cert-manager in K8s)
bao kv put secret/personal/homelab-k8s-talos/cert-manager \
  api_token="your-cloudflare-token"

# Add Nextcloud secrets
bao kv put secret/personal/homelab-podman/nextcloud \
  db_password="secret-db-password" \
  admin_password="secret-admin-password"

# Read secret values
bao kv get secret/personal/homelab-podman/nextcloud
```

### Via Web UI:
Navigate to [https://bao.homelab.example.com](https://bao.homelab.example.com) and browse to **Secrets Engines** -> `secret/`.

---

## 🔌 Consuming Secrets

### 1. In Kubernetes (`homelab-k8s-talos`)
Recommended approach is **External Secrets Operator (ESO)**:
- Authenticates via ServiceAccount token (`auth/kubernetes`).
- Synchronizes secret values into native K8s `Secret` resources:

```yaml
apiVersion: external-secrets.io/v1beta1
kind: ExternalSecret
metadata:
  name: cloudflare-api-token
  namespace: cert-manager
spec:
  refreshInterval: 1h
  secretStoreRef:
    name: openbao-store
    kind: ClusterSecretStore
  target:
    name: cloudflare-api-token-secret
  data:
    - secretKey: api-token
      remoteRef:
        key: personal/homelab-k8s-talos/cert-manager
        property: api_token
```

### 2. In OpenTofu (`.tofu`)
To reference secrets in OpenTofu configurations:

```hcl
data "vault_kv_secret_v2" "cloudflare" {
  mount = "secret"
  name  = "personal/homelab-k8s-talos/cert-manager"
}

# Value reference:
# data.vault_kv_secret_v2.cloudflare.data["api_token"]
```

### 3. In Podman Containers (`nexus`)
Uses **AppRole** (`auth/approle`):
- Credentials stored on nexus at `/home/whoami/containers/.openbao.env` (chmod `600`).
- The script `/home/whoami/containers/sync-secrets.sh` logs in via AppRole, fetches secrets, and generates `.env` files.

Usage on nexus:
```bash
# Sync secrets for a specific container:
/home/whoami/containers/sync-secrets.sh semaphore

# Sync secrets for all containers:
/home/whoami/containers/sync-secrets.sh all
```

---

## 🛠️ Commands Reference

| Command | Description |
|---------|-------------|
| `tofu init` | Initialize OpenTofu and download providers |
| `tofu plan` | Preview changes to OpenBao resources |
| `tofu apply` | Apply configuration to OpenBao |
| `tofu fmt -recursive` | Format HCL and Tofu code |
| `tofu validate` | Validate configuration syntax |
| `bao status` | Check OpenBao cluster health and seal status |
| `bao write -f auth/approle/role/podman-nexus/secret-id` | Generate new `secret_id` for nexus host |
