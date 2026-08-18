# 🏪 Sistema de Loja

Projeto de banco de dados relacional desenvolvido em **MySQL** para representar o funcionamento básico de uma loja.

O banco permite armazenar informações sobre pessoas, clientes, funcionários, produtos e pedidos, estabelecendo relacionamentos entre essas entidades.

## 📌 Sobre o projeto

O sistema foi desenvolvido para praticar conceitos de **modelagem de dados e SQL**, passando pela definição do modelo lógico, criação do modelo físico e povoamento da base de dados.

## 🧩 Modelo lógico

O banco possui as seguintes entidades:

```text
PESSOA
├── CLIENTE
└── FUNCIONARIO

CLIENTE ─────────── PEDIDO
                     │
                     │
FUNCIONARIO ────────┘
                     │
                     │
                  CONTEM
                 /      \
                /        \
           PEDIDO       PRODUTO

Armazena os dados básicos das pessoas cadastradas:

CPF
Nome
Telefone
E-mail
CLIENTE

Representa uma pessoa cadastrada como cliente.

Possui:

Código do cliente
CPF
FUNCIONARIO

Representa uma pessoa cadastrada como funcionário.

Possui:

Código do funcionário
CPF
Cargo
PRODUTO

Armazena os produtos disponíveis na loja.

Possui:

Código do produto
Nome
Preço unitário
Quantidade em estoque
PEDIDO

Armazena os pedidos realizados.

Possui:

Número do pedido
Data do pedido
Valor total
Cliente responsável
Funcionário responsável
CONTEM

Tabela associativa responsável por relacionar pedidos e produtos.

Possui:

Número do pedido
Código do produto
Quantidade
📚 Conceitos praticados
Banco de dados relacional
Modelagem lógica
Modelagem física
SQL
DDL
DML
CREATE DATABASE
CREATE TABLE
INSERT
PRIMARY KEY
FOREIGN KEY
AUTO_INCREMENT
VARCHAR
DECIMAL
DATE
Relacionamentos entre tabelas
Tabela associativa
🛠️ Tecnologias
MySQL
SQL
▶️ Como executar
Instale o MySQL ou utilize uma ferramenta compatível, como MySQL Workbench.
Abra o arquivo loja.sql.
Execute o script.
O banco de dados loja será criado com suas tabelas e dados.
