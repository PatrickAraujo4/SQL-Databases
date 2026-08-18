-- =========================================
-- SISTEMA DE LOJA
-- =========================================

-- =========================================
-- 1. CRIAÇÃO DO BANCO DE DADOS
-- =========================================

CREATE DATABASE loja;

USE loja;


-- =========================================
-- 2. CRIAÇÃO DAS TABELAS
-- =========================================

CREATE TABLE loja.pessoa (
    cpf CHAR(11) PRIMARY KEY,
    nome VARCHAR(100),
    telefone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE loja.cliente (
    codigo_cliente INT PRIMARY KEY AUTO_INCREMENT,
    cpf CHAR(11) NOT NULL,
    FOREIGN KEY (cpf) REFERENCES pessoa(cpf)
);

CREATE TABLE loja.funcionario (
    codigo_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    cpf CHAR(11) NOT NULL,
    cargo VARCHAR(50),
    FOREIGN KEY (cpf) REFERENCES pessoa(cpf)
);

CREATE TABLE loja.produto (
    codigo_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    quantidade_estoque INT NOT NULL
);

CREATE TABLE loja.pedido (
    numero_pedido INT PRIMARY KEY AUTO_INCREMENT,
    data_pedido DATE NOT NULL,
    valor_total DECIMAL(10,2),
    codigo_cliente INT,
    codigo_funcionario INT,
    FOREIGN KEY (codigo_cliente) REFERENCES cliente(codigo_cliente),
    FOREIGN KEY (codigo_funcionario) REFERENCES funcionario(codigo_funcionario)
);

CREATE TABLE loja.contem (
    numero_pedido INT,
    codigo_produto INT,
    quantidade INT NOT NULL,
    PRIMARY KEY (numero_pedido, codigo_produto),
    FOREIGN KEY (numero_pedido) REFERENCES pedido(numero_pedido),
    FOREIGN KEY (codigo_produto) REFERENCES produto(codigo_produto)
);


-- =========================================
-- 3. POVOAMENTO DA BASE DE DADOS
-- =========================================

INSERT INTO pessoa (cpf, nome, telefone, email) VALUES
('11111111111', 'João da Silva', '11999999999', 'joao@email.com'),
('22222222222', 'Maria Oliveira', '11988888888', 'maria@email.com'),
('33333333333', 'Carlos Lima', '11977777777', 'carlos@email.com');


INSERT INTO cliente (cpf) VALUES
('11111111111'),
('22222222222');


INSERT INTO funcionario (cpf, cargo) VALUES
('33333333333', 'Atendente');


INSERT INTO produto (nome, preco_unitario, quantidade_estoque) VALUES
('Placa Mãe B450', 550.00, 10),
('Memória RAM 16GB', 300.00, 25),
('SSD 512GB', 420.00, 15);


INSERT INTO pedido (
    data_pedido,
    valor_total,
    codigo_cliente,
    codigo_funcionario
) VALUES
('2025-06-18', 1250.00, 1, 1),
('2025-06-18', 720.00, 2, 1);


INSERT INTO contem (
    numero_pedido,
    codigo_produto,
    quantidade
) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1);
