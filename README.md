# 🖥️ Documentação: Criação e Troubleshooting de Servidor LAMP no Amazon EC2 via AWS CLI

Este repositório contém minha documentação prática do processo de criação, configuração e solução de problemas de uma instância EC2 com uma pilha **LAMP (Linux, Apache, MariaDB e PHP)**, utilizando a **AWS CLI**, como parte das atividades do programa **AWS re/Start – Escola da Nuvem ☁️**.

Durante o laboratório, implementei totalmente uma aplicação web funcional em uma única instância, com banco de dados, backend e interface web operacional.

---

## 🧠 Habilidades adquiridas

* Criar e configurar instâncias EC2 via linha de comando
* Solucionar erros de execução da AWS CLI e serviços EC2
* Analisar logs e validar execução de scripts de dados do usuário (User Data)
* Criar e gerenciar grupos de segurança e regras de rede
* Instalar e testar serviços Apache, MariaDB e PHP
* Diagnosticar portas abertas usando **nmap**
* Implantar um aplicativo web completo (cafe app) em instância EC2

---

## 🛠️ Tecnologias Utilizadas

<div align="left">
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/amazonwebservices/amazonwebservices-original-wordmark.svg" width="60" height="60"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/bash/bash-original.svg" width="60" height="60"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/linux/linux-original.svg" width="60" height="60"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/apache/apache-original.svg" width="60" height="60"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/mysql/mysql-original-wordmark.svg" width="60" height="60"/>
<img src="https://cdn.jsdelivr.net/gh/devicons/devicon/icons/php/php-original.svg" width="60" height="60"/>
</div>

---

## 📁 Estrutura do Repositório

`ec2-lamp-aws-cli-lab`

```
├── imagens/
├── scripts/
│   ├── create-lamp-instance-v2.sh
│   └── create-lamp-instance-userdata-v2.txt
├── cafe-app/
└── README.md
```

---

## 🔧 Etapas Realizadas

### 1. Conexão ao Servidor de Gerenciamento (CLI Host)

* Conectei via **EC2 Instance Connect**
* Acessei um host Linux pré-configurado
* Todas as operações foram realizadas via terminal com AWS CLI

![acesso via ec2 instance connect](imagens/01-ec2-instance-connect.png)

---

### 2. Configuração da AWS CLI

Configurei o perfil utilizando:

* **Access Key**
* **Secret Access Key**
* **Região**
* **Formato JSON**

```bash
aws configure
```

![aws configure](imagens/02-aws-configure.png)

---

### 3. Execução e Análise de Script com Problemas Intencionais

Baixei, revisei e executei o script:

* Validação de variáveis e parâmetros
* Identificação de recursos dependentes
* Correção de erros de AMI inválida
* Reexecução após ajustes

**Principais desafios solucionados:**

#### 🐞 Problema #1 – InvalidAMIID.NotFound

* AMI configurada incorretamente para a Região

![ami inválida](imagens/03-InvalidAMIID.png)

* Ajustei o script com o ID correto

![correção de erro](imagens/04-AMI-error-fixed.png)

* Validei execução sem erros

![validação execução de script](imagens/05-fixed-script.png)

---

### 4. Diagnóstico de Falha de Acesso ao Site

A instância criou e recebeu IP, porém o site não abriu.

![erro de acesso ao site](imagens/08-cafe-website-error.png)

Verifiquei:

* Portas abertas
* Estado do serviço **httpd**
* Configuração de firewall

Instalei e utilizei o **nmap**:

```bash
sudo yum install -y nmap
nmap -Pn <public-ip>
```

![instalação nmap](imagens/06-nmap-install.png)

Identifiquei regra faltante e corrigi.

![nmap scan](imagens/07-nmap-scan.png)

![correção da regra faltante](imagens/09-nmap-error-fixed.png)

Após ajustes, a página retornou com sucesso:

![site funcional](imagens/11-cafe-website.png)

---

### 5. Provisionamento da Instância LAMP via CLI

O script foi responsável por:

* Criar Security Group
* Definir regras de rede (portas 22 e 80)
* Criar instância EC2
* Executar **User Data** para instalação da pilha:

```bash
Apache + PHP + MariaDB
```

* Instalar aplicação web e scripts SQL

---

### 6. Verificação da Execução do Script de User Data

Analisei logs ao vivo:

```bash
sudo tail -f /var/log/cloud-init-output.log
```

![validação script de user data](imagens/10-user-data-script.png)

Validei:

* Instalação de Apache, MariaDB e PHP sem erros
* Download e extração do app
* Criação do banco de dados
* Aplicação funcional

---

### 7. Testes da Aplicação Web

Acessei:

```
http://34.220.71.146/cafe
```

Validei funcionalidades:

✔️ Página inicial

![página inicial do site](imagens/11-cafe-website.png)

✔️ Menu com itens

![menu do site](imagens/12-cafe-menu.png)

✔️ Inserção de pedidos

![inserção de pedidos](imagens/13-cafe-order.png)

✔️ Histórico de pedidos persistente

![histórico de pedidos](imagens/14-order-history.png)

✔️ Armazenamento no banco

---

## 🚀 Resultado Final

Ao final do laboratório, obtive um servidor EC2 completo:

* Apache funcionando
* Banco MariaDB operante
* Aplicação web funcional
* Dados persistentes no banco
* Acesso público via IP

![arquitetura ec2 lamp](imagens/arquitetura-ec2-lamp.webp)

---

## 🧪 O que aprendi na prática

Este laboratório me ajudou a reforçar:

* A importância de logs para troubleshooting
* Diagnóstico de falhas de rede
* Deploy automatizado com User Data
* Tomada de decisão técnica com base em evidências
* Criação de ambientes reproducíveis via script

---

## 🏁 Conclusão

Concluí com sucesso:

* Provisionamento automatizado via AWS CLI
* Solução de problemas de infraestrutura
* Implantação de aplicação web completa
* Testes funcionais e validações de rede

---

⚠️ ***Observação***

Este laboratório foi realizado em um **ambiente sandbox da AWS**, disponibilizado apenas para fins educacionais. Nesse tipo de ambiente, o acesso é temporário e os **recursos são automaticamente encerrados e excluídos ao final da sessão**.

Informações como **Account ID ou nome do usuário do laboratório podem aparecer nos prints**, mas **não representam risco de segurança**, pois não pertencem a uma conta real e não permitem qualquer acesso externo.


