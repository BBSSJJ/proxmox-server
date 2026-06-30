output "master_ip" {
  description = "마스터 노드 IP"
  value       = var.master_ip
}

output "worker_ips" {
  description = "워커 노드 IP 목록"
  value       = var.worker_ips
}

output "master_vm_id" {
  description = "마스터 노드 VM ID"
  value       = proxmox_virtual_environment_vm.k8s_master.vm_id
}

output "worker_vm_ids" {
  description = "워커 노드 VM ID 목록"
  value       = proxmox_virtual_environment_vm.k8s_worker[*].vm_id
}

output "ssh_connect" {
  description = "SSH 접속 명령어"
  value = {
    master   = "ssh ubuntu@${split("/", var.master_ip)[0]}"
    worker_1 = "ssh ubuntu@${split("/", var.worker_ips[0])[0]}"
    worker_2 = "ssh ubuntu@${split("/", var.worker_ips[1])[0]}"
  }
}
