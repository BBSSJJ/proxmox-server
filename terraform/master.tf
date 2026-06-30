resource "proxmox_virtual_environment_vm" "k8s_master" {
  name      = "k8s-master"
  node_name = var.proxmox_node
  tags      = ["kubernetes", "master"]

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
  }

  # OS 디스크 (cloud image에서 부팅)
  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_download_file.ubuntu_cloud_image.id
    interface    = "scsi0"
    size         = 30
    discard      = "on"
    ssd          = true
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }

  initialization {
    datastore_id      = "local-lvm"
    user_data_file_id = proxmox_virtual_environment_file.cloud_init.id

    dns {
      servers = var.dns_servers
    }

    ip_config {
      ipv4 {
        address = var.master_ip
        gateway = var.network_gateway
      }
    }
  }

  agent {
    enabled = true
  }

  # 부팅 순서: 디스크 우선
  boot_order = ["scsi0"]
}
