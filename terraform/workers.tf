resource "proxmox_virtual_environment_vm" "k8s_worker" {
  count     = 2
  name      = "k8s-worker-${count.index + 1}"
  node_name = var.proxmox_node
  tags      = ["kubernetes", "worker"]

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    file_id      = proxmox_download_file.ubuntu_cloud_image.id
    interface    = "scsi0"
    size         = 20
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
        address = var.worker_ips[count.index]
        gateway = var.network_gateway
      }
    }
  }

  agent {
    enabled = true
  }

  boot_order = ["scsi0"]
}
