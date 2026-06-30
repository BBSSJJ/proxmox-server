terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
  }

  required_version = ">= 1.5.0"
}

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true

  ssh {
    agent       = false
    username    = "root"
    private_key = file(pathexpand("~/.ssh/id_ed25519"))

    # Tailscale IP로 SSH 접속 (로컬 IP 192.168.45.50 대신)
    node {
      name    = var.proxmox_node
      address = var.proxmox_ssh_host
      port    = 22
    }
  }
}
