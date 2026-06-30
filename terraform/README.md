# Terraform - VM 프로비저닝

Proxmox VE 위에 쿠버네티스 클러스터용 VM 3개를 자동으로 프로비저닝합니다.

## 구성

| 역할 | VM 이름 | CPU | RAM | 디스크 | 기본 IP |
|---|---|---|---|---|---|
| Control Plane | k8s-master | 2코어 | 4GB | 30GB | 192.168.45.100 |
| Worker | k8s-worker-1 | 2코어 | 2GB | 20GB | 192.168.45.101 |
| Worker | k8s-worker-2 | 2코어 | 2GB | 20GB | 192.168.45.102 |

- OS: Ubuntu 24.04 (cloud image)
- cloud-init으로 SSH 키, 네트워크, `qemu-guest-agent` 자동 설정

## 사전 준비

### 1. Proxmox VE 설치
노트북/서버에 [Proxmox VE](https://www.proxmox.com/en/downloads)를 설치합니다.

### 2. Terraform 설치 (macOS)
```bash
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
```

### 3. SSH 키 준비
```bash
# 키가 없으면 생성
ssh-keygen -t ed25519

# 공개키 확인 (terraform.tfvars에 필요)
cat ~/.ssh/id_ed25519.pub
```

### 4. Proxmox API 토큰 발급
1. Proxmox 웹 UI 접속 (`https://<PROXMOX_IP>:8006`)
2. `Datacenter` → `Permissions` 탭 → `API Tokens` → `Add`
3. User: `root@pam`, Token ID: `terraform`, Privilege Separation: **체크 해제**
4. 발급된 Secret 값 저장 (다시 볼 수 없음)

### 5. Proxmox에 SSH 공개키 등록
```bash
ssh-copy-id -i ~/.ssh/id_ed25519.pub root@<PROXMOX_IP>
```

## 사용 방법

### 1. 저장소 클론
```bash
git clone <repo-url>
cd proxmox-server/terraform
```

### 2. terraform.tfvars 작성
```bash
cp terraform.tfvars.example terraform.tfvars
```

`terraform.tfvars` 파일을 열어 값을 채웁니다:

```hcl
proxmox_endpoint  = "https://<PROXMOX_IP>:8006/"
proxmox_api_token = "root@pam!terraform=<YOUR_SECRET>"
proxmox_node      = "pve"               # Proxmox 노드 이름
proxmox_ssh_host  = "<PROXMOX_IP>"      # Tailscale 쓰면 Tailscale IP

ssh_public_key  = "ssh-ed25519 AAAA..."  # cat ~/.ssh/id_ed25519.pub

network_gateway = "192.168.1.1"          # 공유기 IP
master_ip       = "192.168.1.100/24"     # 마스터 노드 IP
worker_ips      = ["192.168.1.101/24", "192.168.1.102/24"]
```

> `terraform.tfvars`는 `.gitignore`에 포함되어 있어 깃허브에 올라가지 않습니다.

### 3. 실행
```bash
terraform init
terraform plan   # 변경사항 미리보기
terraform apply  # VM 생성 (약 5분 소요)
```

### 4. 접속 확인
apply 완료 후 출력되는 SSH 명령어로 접속합니다:
```bash
ssh ubuntu@192.168.1.100  # master
ssh ubuntu@192.168.1.101  # worker-1
ssh ubuntu@192.168.1.102  # worker-2
```

### VM 삭제
```bash
terraform destroy
```

## 파일 구조

```
terraform/
├── provider.tf        # bpg/proxmox provider 설정
├── variables.tf       # 변수 선언
├── terraform.tfvars   # 실제 값 (gitignore됨)
├── images.tf          # Ubuntu 24.04 cloud image 다운로드
├── cloudinit.tf       # cloud-init 설정 파일
├── master.tf          # 마스터 노드 VM
├── workers.tf         # 워커 노드 VM (x2)
└── outputs.tf         # 접속 정보 출력
```

## 다음 단계

VM 프로비저닝 완료 후 Ansible로 쿠버네티스를 설치합니다. → [ansible/README.md](../ansible/README.md)
