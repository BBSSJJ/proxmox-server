# Ansible - 쿠버네티스 설치

Terraform으로 VM이 준비된 후 실행합니다.

## 사전 준비

```bash
brew install ansible
```

## inventory.ini 수정

VM IP가 다르다면 `inventory.ini`를 수정합니다:

```ini
[master]
k8s-master ansible_host=192.168.45.100

[workers]
k8s-worker-1 ansible_host=192.168.45.101
k8s-worker-2 ansible_host=192.168.45.102
```

## 실행

```bash
cd ansible/

# 접속 확인
ansible all -i inventory.ini -m ping

# 쿠버네티스 설치
ansible-playbook -i inventory.ini site.yml
```

## 설치 내용

| Role | 대상 | 작업 |
|---|---|---|
| common | 전체 | swap 끄기, containerd, kubeadm/kubelet/kubectl 설치 |
| master | 마스터 | kubeadm init, Calico CNI 설치 |
| worker | 워커 | kubeadm join |

## 설치 완료 후

마스터 노드에서 클러스터 상태 확인:

```bash
ssh ubuntu@192.168.45.100
kubectl get nodes
```

모든 노드가 `Ready` 상태면 완료입니다.
