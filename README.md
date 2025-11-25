# 📘 DevOps -- Automação de Configuração com Ansible

Projeto criado como parte do **plano de estudos DevOps**, com
foco em automação de configuração utilizando **Ansible** e
provisionamento de infraestrutura com **Terraform**.

O objetivo é **criar uma instância EC2 na AWS usando Terraform** e, em
seguida, **configurar automaticamente o Nginx usando Ansible**,
aplicando boas práticas de versionamento e organização.

------------------------------------------------------------------------

## 🛠️ Tecnologias utilizadas

-   **Terraform** (provisionamento da infraestrutura AWS)
-   **Ansible** (configuração e automação do servidor)
-   **AWS EC2** (Ubuntu 22.04 LTS)
-   **Git & GitHub** (controle de versão)
-   **WSL2 + Ubuntu** (máquina controladora para rodar Ansible e
    Terraform)
-   **VSCode** (editor principal)

------------------------------------------------------------------------

## 📁 Estrutura do Projeto

    devops-ansible/
    ├─ terraform/
    │  ├─ main.tf
    │  ├─ variables.tf
    │  └─ outputs.tf
    ├─ ansible/
    │  ├─ inventory.ini
    │  ├─ playbook.yml
    │  └─ roles/
    │     └─ nginx/
    │        ├─ tasks/main.yml
    │        ├─ handlers/main.yml
    │        ├─ templates/default.conf.j2
    │        └─ vars/main.yml
    ├─ .gitignore
    └─ README.md

------------------------------------------------------------------------

## 🚀 O que este projeto faz?

### ✔️ 1. Provisiona infraestrutura com Terraform

-   Cria:
    -   Uma instância EC2 Ubuntu
    -   Grupo de segurança liberando **SSH (22)** e **HTTP (80)**
    -   Key pair baseado em uma chave SSH local
-   Recupera o IP público da instância via **outputs**

### ✔️ 2. Configura Nginx com Ansible

-   Cria role Nginx com:
    -   Instalação do pacote
    -   Gerenciamento do serviço
    -   Template de configuração
-   Executa remotamente via SSH usando o inventário gerado manualmente

### ✔️ 3. Adota boas práticas DevOps

-   Separação clara entre **infraestrutura (Terraform)** e
    **configuração (Ansible)**
-   Repositório versionado no **GitHub**
-   Estrutura padronizada com roles
-   Uso de `data sources` no Terraform para evitar AMIs fixas
-   `.gitignore` para evitar vazamento de chaves e arquivos sensíveis

------------------------------------------------------------------------

## ▶️ Como executar

### 1) Clone o repositório

``` bash
git clone git@github.com:HugoCarvalh0/devops-ansible.git
cd devops-ansible
```

### 2) Provisione a infraestrutura (Terraform)

``` bash
cd terraform
terraform init
terraform apply
```

Guarde o **IP público** gerado.

### 3) Atualize o inventário do Ansible

Edite `ansible/inventory.ini`:

    [web]
    IP_PUBLICO ansible_user=ubuntu ansible_private_key_file=~/.ssh/ansible

### 4) Execute o playbook

``` bash
cd ../ansible
ansible-playbook -i inventory.ini playbook.yml
```

### 5) Acesse no navegador:

    http://IP_PUBLICO

Você deverá ver a seguinte mensagem "Servidor configurado por Ansible!".

------------------------------------------------------------------------

## 📄 Licença

Este projeto é apenas para fins educacionais.
