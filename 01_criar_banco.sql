-- ============================================================
--  Loja Database — DDL Script
--  Criação do banco de dados e estrutura das tabelas
--  Autora: Gabrielle Simone Cunha
-- ============================================================

CREATE DATABASE IF NOT EXISTS Loja
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE Loja;

-- ------------------------------------------------------------
-- Tabela: Cliente
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Cliente (
  id_cliente   INT          NOT NULL AUTO_INCREMENT,
  nome         VARCHAR(100) NOT NULL,
  email        VARCHAR(100) NOT NULL,
  telefone     VARCHAR(20),
  cpf          CHAR(11)     NOT NULL,
  PRIMARY KEY (id_cliente),
  UNIQUE KEY uq_cliente_cpf   (cpf),
  UNIQUE KEY uq_cliente_email (email)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: Categoria
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Categoria (
  id_categoria INT          NOT NULL AUTO_INCREMENT,
  nome         VARCHAR(80)  NOT NULL,
  PRIMARY KEY (id_categoria)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: Produto
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Produto (
  id_produto   INT            NOT NULL AUTO_INCREMENT,
  nome         VARCHAR(100)   NOT NULL,
  descricao    TEXT,
  preco        DECIMAL(10,2)  NOT NULL,
  estoque      INT            NOT NULL DEFAULT 0,
  id_categoria INT            NOT NULL,
  PRIMARY KEY (id_produto),
  CONSTRAINT fk_produto_categoria
    FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: Pedido
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS Pedido (
  id_pedido    INT          NOT NULL AUTO_INCREMENT,
  id_cliente   INT          NOT NULL,
  data_pedido  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status       ENUM('pendente','processando','enviado','entregue','cancelado')
               NOT NULL DEFAULT 'pendente',
  PRIMARY KEY (id_pedido),
  CONSTRAINT fk_pedido_cliente
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: ItemPedido  (N:N entre Pedido e Produto)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS ItemPedido (
  id_item      INT           NOT NULL AUTO_INCREMENT,
  id_pedido    INT           NOT NULL,
  id_produto   INT           NOT NULL,
  quantidade   INT           NOT NULL,
  preco_unit   DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_item),
  CONSTRAINT fk_item_pedido
    FOREIGN KEY (id_pedido)  REFERENCES Pedido(id_pedido),
  CONSTRAINT fk_item_produto
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- Tabela: ContaReceber
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS ContaReceber (
  id_conta      INT           NOT NULL AUTO_INCREMENT,
  id_pedido     INT           NOT NULL,
  valor         DECIMAL(10,2) NOT NULL,
  data_venc     DATE          NOT NULL,
  data_pgto     DATE,
  situacao      ENUM('1','2','3') NOT NULL DEFAULT '1',
  -- 1 = Conta registrada | 2 = Conta cancelada | 3 = Conta paga
  PRIMARY KEY (id_conta),
  CONSTRAINT fk_conta_pedido
    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido)
) ENGINE=InnoDB;
