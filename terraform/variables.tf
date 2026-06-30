variable "proxmox_endpoint" {
  description = "Proxmox VE API endpoint (예: https://192.168.1.100:8006/)"
  type        = string
}

variable "proxmox_api_token" {
  description = "Proxmox API 토큰 (형식: user@pam!token-id=secret)"
  type        = string
  sensitive   = true
}

variable "proxmox_node" {
  description = "Proxmox 노드 이름"
  type        = string
  default     = "pve"
}

variable "proxmox_ssh_host" {
  description = "Proxmox SSH 접속 호스트 (Tailscale IP)"
  type        = string
}

variable "ssh_public_key" {
  description = "VM에 등록할 SSH 공개키 (cat ~/.ssh/id_ed25519.pub)"
  type        = string
}

variable "network_gateway" {
  description = "게이트웨이 IP"
  type        = string
}

variable "master_ip" {
  description = "마스터 노드 IP (CIDR 형식, 예: 192.168.45.100/24)"
  type        = string
}

variable "worker_ips" {
  description = "워커 노드 IP 목록 (CIDR 형식)"
  type        = list(string)
}

variable "dns_servers" {
  description = "VM에 설정할 DNS 서버 목록"
  type        = list(string)
  default     = ["8.8.8.8", "8.8.4.4"]
}
