# Proxmox local 스토리지에 snippets 콘텐츠 타입 활성화
resource "terraform_data" "enable_snippets" {
  connection {
    type        = "ssh"
    user        = "root"
    private_key = file(pathexpand("~/.ssh/id_ed25519"))
    host        = var.proxmox_ssh_host
  }

  provisioner "remote-exec" {
    inline = ["pvesm set local --content iso,vztmpl,backup,snippets"]
  }
}

# cloud-init 파일: SSH 키 + qemu-guest-agent 자동 설치
resource "proxmox_virtual_environment_file" "cloud_init" {
  depends_on   = [terraform_data.enable_snippets]
  content_type = "snippets"
  datastore_id = "local"
  node_name    = var.proxmox_node

  source_raw {
    data = <<-EOF
      #cloud-config
      users:
        - name: ubuntu
          sudo: ALL=(ALL) NOPASSWD:ALL
          shell: /bin/bash
          ssh_authorized_keys:
            - ${var.ssh_public_key}
      packages:
        - qemu-guest-agent
      runcmd:
        - systemctl enable qemu-guest-agent
        - systemctl start qemu-guest-agent
      EOF
    file_name = "k8s-cloud-init.yaml"
  }
}
