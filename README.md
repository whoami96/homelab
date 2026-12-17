# Homelab

Infrastructure-as-Code and rootless container stacks for my homelab environment, powered by **Podman**, **OpenBao**, **OpenTofu**, **systemd/journald**, and **Proxmox**.

All secrets (database passwords, API tokens, Discord webhooks) are stored externally in **OpenBao** and injected at runtime via `.env` files — no secrets are committed to this repository.

---

## Repository Structure

| Path | Description |
| :--- | :--- |
| [`podman/`](podman/) | Rootless Podman Compose stacks and service configurations |
| [`tofu/openbao/`](tofu/openbao/) | Declarative OpenBao configuration (KV v2 mounts, RBAC policies, AppRole & Kubernetes auth backends) |

---

## Container Services (`podman/`)

| Directory | Service | Description | Ports |
| :--- | :--- | :--- | :--- |
| [`podman/diun`](podman/diun) | **Diun** | Container image update notifier (Discord notifications via `DIUN_DISCORD_WEBHOOK_URL`) | Socket |
| [`podman/koinsight`](podman/koinsight) | **KoInsight** | KOReader reading statistics and sync server | `3005` |
| [`podman/minio`](podman/minio) | **MinIO** | S3-compatible object storage (OpenTofu state backend) | `9002` (API), `9001` (Console) |
| [`podman/monitoring`](podman/monitoring) | **Monitoring Stack** | Prometheus, Alertmanager, Grafana, Loki, Promtail, exporters | `3000`, `9080`, `3100`, `9093` |
| [`podman/navidrome`](podman/navidrome) | **Navidrome** | Music streaming server (Subsonic API) | `4533` |
| [`podman/nextcloud`](podman/nextcloud) | **Nextcloud** | Self-hosted cloud + MariaDB + Redis | `8080` |
| [`podman/npm`](podman/npm) | **Nginx Proxy Manager** | Reverse proxy with Let's Encrypt TLS | `80`, `81`, `443` |
| [`podman/pihole`](podman/pihole) | **Pi-hole + Unbound** | DNS ad-blocking and recursive resolver | `53`, `8070` |
| [`podman/portainer`](podman/portainer) | **Portainer CE** | Container management UI via Podman socket | `9000`, `9443` |
| [`podman/semaphore`](podman/semaphore) | **Semaphore UI** | Web UI for Ansible playbooks + MariaDB | `4000` |
| [`podman/transmission`](podman/transmission) | **Transmission** | BitTorrent client with web UI | `9091`, `51413` |
| [`podman/wallabag`](podman/wallabag) | **Wallabag** | Self-hosted read-it-later app + MariaDB + Redis | `8088` |
| [`podman/wireguard`](podman/wireguard) | **WireGuard VPN** | Remote VPN access + Prometheus exporter | `51820/udp`, `9586` |

---

## Running Services

Enable the rootless Podman user socket and linger:

```bash
systemctl --user enable --now podman.socket
loginctl enable-linger "$USER"
```

Start a stack:

```bash
cd podman/<service>
cp .env.example .env   # fill in values or sync from OpenBao
podman-compose up -d
```

For OpenBao declarative setup, see [`tofu/openbao/README.md`](tofu/openbao/README.md).
