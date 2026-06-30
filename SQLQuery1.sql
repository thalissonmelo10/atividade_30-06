CREATE DATABASE ControleEstoque;

USE ControleEstoque;

CREATE TABLE fornecedores (
       id_fornecedor INT PRIMARY KEY IDENTITY(1,1),
  razao_social VARCHAR(100) NOT NULL,
  cnpj CHAR(18) UNIQUE,
  email VARCHAR(100) UNIQUE,
  telefone VARCHAR(20)
);

CREATE TABLE categorias (
       id_categoria INT PRIMARY KEY IDENTITY(1,1),
  nome_categoria VARCHAR(50) UNIQUE
);

CREATE TABLE produtos (
       id_produto INT PRIMARY KEY IDENTITY(1,1),
  nome_produto VARCHAR(100),
  codigo_barras VARCHAR(30),
  preco DECIMAL (10,2),
  quantidade_estoque INT,
  id_categoria INT,
  id_fornecedor INT,
  FOREIGN KEY (id_categoria) REFERENCES categorias (id_categoria),
  FOREIGN KEY (id_fornecedor) REFERENCES fornecedores (id_fornecedor)
);

CREATE TABLE funcionario (
       id_funcionario INT PRIMARY KEY IDENTITY(1,1),
  nome_funcionario VARCHAR(100) NOT NULL,
  cpf CHAR(11) UNIQUE,
  email VARCHAR(50) UNIQUE
);

CREATE TABLE movimentacoes (
	 id_movimentacoes INT PRIMARY KEY IDENTITY(1,1),
	 id_produto INT,
	 id_funcionarios INT,
	 tipo_movimentacao VARCHAR(10),
	 quantidade INT NOT NULL,
	 data_movimentacao DATE,
	 FOREIGN KEY (id_produto) REFERENCES produtos (id_produto),
	 FOREIGN KEY (id_funcionarios) REFERENCES funcionarios (id_funcionario),
	 CHECK (tipo_movimentacao IN ('ENTRADA','SAIDA')),
);

CREATE TABLE pedidoCompra(
	  id_pedido INT PRIMARY KEY IDENTITY(1,1),
	  id_fornecedor INT,
	  data_pedido DATE,
	  valor_total DECIMAL(10,2),
	  FOREIGN KEY (id_fornecedor) REFERENCES fornecedores (id_fornecedor),
	  CHECK (valor_total >0)
	);

CREATE TABLE itensPedidos(
	 id_item INT PRIMARY KEY IDENTITY(1,1),
	 id_pedido INT,
	 id_produto INT,
	 quantidade INT NOT NULL,
	 valor_unitario DECIMAL	(10,2),
	 FOREIGN KEY (id_pedido) REFERENCES pedidoCompra (id_pedido),
	 FOREIGN KEY (id_produto) REFERENCES produtos (id_produto),
	
	);
