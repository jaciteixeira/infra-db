# 🗄️ Banco de Dados Postgres — Kubernetes (Terraform + GitHub Actions)

Este repositório contém o código Terraform responsável por provisionar o **banco de dados PostgreSQL** dentro do **cluster EKS** já existente, utilizando **Kubernetes resources**.

---

## 🧩 Arquitetura

Os recursos criados via Terraform incluem:

- **Secret Kubernetes** – Credenciais do banco (`POSTGRES_USER`, `POSTGRES_PASSWORD`, `POSTGRES_DB`);
- **Deployment** – Pod com a imagem `postgres:14`;
- **Service (ClusterIP)** – Exposição interna para comunicação entre microserviços.

Todos os manifests são gerados dinamicamente via Terraform.

---

## ⚙️ Automação CI/CD

A automação é feita com **GitHub Actions**, utilizando o workflow `.github/workflows/deploy-infra-db.yml`.

### 🔁 Fluxo de Deploy

1. Cada modificação na infraestrutura (ex.: ajustar recursos, alterar imagem, etc.) é feita em uma branch.  
2. Um **Pull Request (PR)** é aberto para a `main`.  
3. O workflow executa:
   - `terraform validate`
   - `terraform plan`
4. Após o merge do PR na `main`, o pipeline executa automaticamente:
   - `terraform apply -auto-approve`
   - Criando ou atualizando os recursos no cluster.

---

## 🔒 Boas práticas aplicadas
- Branch `main` protegida contra push direto.
- Uso de **GitHub Secrets**:
  - `AWS_ACCESS_KEY_ID`
  - `AWS_SECRET_ACCESS_KEY`
- Deploy automatizado e versionado com Terraform.

---

## 📂 Estrutura de Arquivos

```
infra-db/
├── main.tf               # Recursos Kubernetes (Secret, Deployment, Service)
├── provider.tf           # Providers AWS e Kubernetes
├── variables.tf          # Variáveis da aplicação
└── .github/
    └── workflows/
        └── deploy-infra-db.yml  # Workflow de automação
```

---

## 🌐 Requisitos

- Cluster EKS existente e ativo (nome: `techchallenge-eks`);
- Credenciais AWS com acesso a EKS e permissões de leitura no cluster;
- Terraform >= 1.7.0.

---

## 🧠 Comandos úteis

```bash
terraform init
terraform plan
terraform apply -auto-approve
terraform destroy
```

---

#### Infraestrutura de banco de dados gerenciada via Kubernetes + Terraform + GitHub Actions.
