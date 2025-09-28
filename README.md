# EKS VPC Cluster - Lesson 5-6

Цей проект створює AWS EKS кластер з VPC за допомогою Terraform.

## Архітектура

- **VPC**: Віртуальна приватна хмара з публічними та приватними підмережами
- **EKS Cluster**: Kubernetes кластер з керованими node groups
- **Node Groups**: 
  - `cpu-nodes`: t3.medium інстанси для звичайних робочих навантажень

## Структура проекту

```
eks-vpc-cluster/
├── main.tf              # Головний файл конфігурації
├── variables.tf         # Змінні
├── outputs.tf          # Вихідні значення
├── terraform.tf        # Налаштування Terraform
├── backend.tf          # Backend конфігурація
├── vpc/                # Модуль VPC
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tf
├── eks/                # Модуль EKS
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tf
└── README.md
```

## Використання

### Попередні вимоги

- AWS CLI налаштований
- Terraform встановлений
- kubectl встановлений

### Розгортання

1. Ініціалізація:
```bash
terraform init
```

2. Перевірка плану:
```bash
terraform plan
```

3. Застосування конфігурації:
```bash
terraform apply
```

### Підключення до кластера

```bash
aws eks --region eu-central-1 update-kubeconfig --name eks-cluster
kubectl get nodes
```

## Параметри

| Параметр | За замовчуванням | Опис |
|----------|------------------|------|
| region | eu-central-1 | AWS регіон |
| vpc_name | eks-vpc | Ім'я VPC |
| cluster_name | eks-cluster | Ім'я EKS кластера |
| cluster_version | 1.28 | Версія Kubernetes |

## Node Groups

### CPU Nodes
- **Instance Type**: t3.medium
- **Min Size**: 1
- **Max Size**: 3  
- **Desired Size**: 2
- **Labels**: node-type=cpu

## Очищення ресурсів

```bash
terraform destroy
```

## Автор

**Ім'я**: [Olena]
**Прізвище**: [Bogoliubova]
**Урок**: 5-6
**Тема**: VPC та EKS інфраструктура