# 🚀 Demo Guiada: Devin + GitHub + OCI Resource Manager

Este guia é um **passo a passo prático** para você acompanhar a demo e executar o fluxo completo:

Devin → GitHub → OCI Resource Manager → Terraform → Infra na OCI

---

# ✅ Pré-requisitos

Antes de começar, você já deve ter:

- Conta na OCI
- Conta no GitHub
- Acesso ao Devin
- Uma SSH public key

---

# 🔹 Passo 1 — Habilitar integração do Devin com GitHub

1. Acesse o Devin
2. Vá em **Settings → Integrations**
3. Conecte com o GitHub
4. Autorize acesso aos repositórios (ou selecione manualmente depois)

---

# 🔹 Passo 2 — Criar repositório no GitHub

1. Acesse: https://github.com/new  
2. Crie um repositório com:

---

# 🔹 Passo 3 — Habilitar a integração do Devin com o GitHub

1. Acesse: https://app.devin.ai/org/thiaagomes/settings/integrations
2. Conecte Github

---

# 🔹 Passo 4 — Gerar Terraform com Devin

1. No Devin, vá em Sessions abra uma sessão e cole o prompt abaixo:

Implement a Terraform project in the repository oci-terraform-demo.

IMPORTANT:
- Use a single commit
- Open only one PR
- Do not create multiple branches
- Keep it simple and clean

Project requirements:
- Terraform >= 1.5
- Compatible with Oracle Cloud Infrastructure (OCI)
- Ready for OCI Resource Manager (ORM)

Resources:
- 1 VCN
- 1 public subnet
- 1 NSG allowing SSH (port 22)
- 1 compute instance (VM)

Project structure:
- main.tf
- variables.tf
- outputs.tf
- provider.tf
- terraform.tfvars.example
- schema.yaml (for ORM)
- README.md

Requirements:
- All variables parameterized (compartment_id, region, ssh_public_key, etc.)
- Add useful outputs (public IP, subnet OCID, etc.)
- Keep naming clean and consistent

After implementing:
- Commit all files in a single commit
- Open one PR
- Show me the summary of changes

---

# 🔹 Passo 5 — Revisar o Pull Request criado pelo Devin

1. Vá até o repositório oci-terraform-demo no GitHub
2. Abra o Pull Request criado pelo Devin
3. Revise os arquivos gerados

main.tf
variables.tf
outputs.tf
provider.tf
terraform.tfvars.example
schema.yaml
README.md

---

# 🔹 Passo 6 — Criar o token de acesso no GitHub

1. Vá em Settings → Developer settings → Personal access tokens → Fine-grained tokens
2. Gere um token (Copie ele e cole em algum bloco de notas,você usará esse token na criação do provider do GitHub dentro da OCI)

---

# 🔹 Passo 7 — Criar o Configuration Source Provider no OCI

1. Vá em Developer Services → Resource Manager → Configuration Source Providers
2. Create Configuration Source Provider e preencha os campos: 
Name: github-provider
Type: Github
Server URL: https://github.com
Personal Access Token: Cole o token gerado no GitHub

---

# 🔹 Passo 8 — Criar a Stack no OCI Resource Manager

1. Vá em Developer Services → Resource Manager → Stacks
2. Create Stack → Source code control system
![alt text](image.png)

---

# 🔹 Passo 9 — Preencher as variáveis da Stack 

1. Exemplo: CIDR VCN 10.0.0.0/16 Subnet CIDR 10.0.1.0/24

---

# 🔹 Passo 10 — Executar o Plan e Apply no OCI Resource Manager

1. Após criar a stack, abra a stack no OCI Resource Manager e clique em Actions → Plan
2. Com o plan concluído com sucesso, clique em Actions → Apply

---

# 🔹 Passo 11 — Validar os recursos criados

1. Navegue no OCI para verificar os recursos que foram criados 

```text
Name: oci-terraform-demo