# Tutorial TerraForm & AWS

Tutorial simples para instalação do Terraform e a criação da sua primeira IaC (Infrastructure as Code)

## Passo 1 | Instalar o terraform em seu computador.

* **Download:** [https://developer.hashicorp.com/terraform/downloads](https://developer.hashicorp.com/terraform/downloads)

Após o download, siga as instruções para instalar o Terraform e garantir que o executável esteja no seu PATH.

-----

## Passo 2 | Configurar as credenciais da AWS

O Terraform precisa de credenciais para se conectar à sua conta da AWS. A forma mais simples de fazer isso é usando o AWS CLI.

1. Instale o **AWS CLI** em seu terminal no Link: [https://aws.amazon.com/cli/](https://aws.amazon.com/cli/)

2. Após instalar o **AWS CLI** execute o comando 'aws configure' e insira suas chaves de acesso (Access Key ID e Secret Access Key) e a região padrão.

3. Oberservação: caso sua conta sejam uma IAM, será necessário que você modifique o arquivo em '~/.aws/credentials' com as suas chaves e o token. o aquivo deve ser modificado usando a ferramenta de editor de texto do seu padrão e deve seguir esse formato:

```bash
[default]
aws_access_key_id= *access key*
aws_secret_access_key *scret key*
aws_session_token= *token* 
```

## Passo 3 | Comandos Terraform

Após configurar seu AWS CLI, entre na pasta 'main_terraform' e rode os seguintes comandos para criar sua infraestrutura.

1. Terraform Init | Comando para iniciar seu ambiente terraform.

```bash
terraform init 
```

2. Terraform Plan | Comando para planejar sua infraestrutura em nuvem, ele fará algumas validações e retornará erros caso existam no seu código terraform.

```bash
terraform plan 
```

3. Terraform Apply | Comando que dá executa a criação do seu ambiente na nuvem.

```bash
terraform apply
```

4. Terraform Destory | Comando para remover a infraestrutura após a conclusão do laboratorio.

```bash
terraform destroy
```

# FIM.