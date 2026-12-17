terraform {
  required_version = ">= 1.8.0"

  backend "s3" {
    bucket   = "tofu-states"
    key      = "homelab-openbao/terraform.tfstate"
    region   = "main"
    endpoint = "https://s3.homelab.example.com"

    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    use_path_style              = true
  }

  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 4.4.0"
    }
  }
}

provider "vault" {
  address = var.openbao_address
  # Authentication is handled automatically via:
  # 1. VAULT_TOKEN / BAO_TOKEN environment variable
  # 2. ~/.vault-token file created after 'bao login'
}
