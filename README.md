# proxmox-server

홈서버 Proxmox VE 위에 쿠버네티스 클러스터를 구축하는 IaC 프로젝트입니다.

- **Terraform**: VM 프로비저닝 (Proxmox에 VM 생성)
- **Ansible**: 쿠버네티스 설치 (VM에 k8s 구성)

## 아키텍처

```
Proxmox VE (홈서버)
├── k8s-master   (Control Plane) - 4GB RAM, 30GB
├── k8s-worker-1 (Worker)        - 2GB RAM, 20GB
└── k8s-worker-2 (Worker)        - 2GB RAM, 20GB
```

## 디렉토리 구조

```
proxmox-server/
├── terraform/   # VM 프로비저닝
└── ansible/     # 쿠버네티스 설치
```

## 사용 순서

### Step 1. Terraform으로 VM 생성
→ [terraform/README.md](terraform/README.md)

### Step 2. Ansible로 쿠버네티스 설치
→ [ansible/README.md](ansible/README.md)
