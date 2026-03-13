-- ============================================================
--  Loja Database — DML Script
--  Inserção de dados de exemplo
--  Autora: Gabrielle Simone Cunha
-- ============================================================

USE Loja;

-- ------------------------------------------------------------
-- Clientes
-- ------------------------------------------------------------
INSERT INTO Cliente (nome, email, telefone, cpf) VALUES
  ('Ana Souza',      'ana.souza@email.com',      '(11) 91111-1111', '11122233344'),
  ('Bruno Lima',     'bruno.lima@email.com',      '(11) 92222-2222', '22233344455'),
  ('Carla Mendes',   'carla.mendes@email.com',    '(11) 93333-3333', '33344455566'),
  ('Diego Ferreira', 'diego.ferreira@email.com',  '(11) 94444-4444', '44455566677'),
  ('Eva Martins',    'eva.martins@email.com',      '(11) 95555-5555', '55566677788');

-- ------------------------------------------------------------
-- Categorias
-- ------------------------------------------------------------
INSERT INTO Categoria (nome) VALUES
  ('Eletrônicos'),
  ('Periféricos'),
  ('Acessórios');

-- ------------------------------------------------------------
-- Produtos
-- ------------------------------------------------------------
INSERT INTO Produto (nome, descricao, preco, estoque, id_categoria) VALUES
  ('Notebook Pro 15',   'Notebook com processador Intel i7, 16GB RAM, SSD 512GB', 4599.90, 10, 1),
  ('Monitor Full HD',   'Monitor 24" IPS 1920x1080 75Hz',                          899.90, 25, 1),
  ('Teclado Mecânico',  'Teclado mecânico switch Blue com iluminação RGB',          349.90, 50, 2),
  ('Mouse Gamer',       'Mouse gamer 12000 DPI 7 botões programáveis',              199.90, 60, 2),
  ('Cabo HDMI 2m',      'Cabo HDMI 2.0 4K suporte a 60Hz 2 metros',                 39.90, 100, 3),
  ('Suporte Notebook',  'Suporte ergonômico ajustável para notebook',               129.90, 30, 3);

-- ------------------------------------------------------------
-- Pedidos
-- ------------------------------------------------------------
INSERT INTO Pedido (id_cliente, data_pedido, status) VALUES
  (1, '2025-01-10 10:30:00', 'entregue'),
  (2, '2025-01-15 14:00:00', 'entregue'),
  (3, '2025-02-01 09:15:00', 'enviado'),
  (4, '2025-02-20 11:45:00', 'processando'),
  (5, '2025-03-05 16:00:00', 'pendente');

-- ------------------------------------------------------------
-- Itens dos Pedidos
-- ------------------------------------------------------------
INSERT INTO ItemPedido (id_pedido, id_produto, quantidade, preco_unit) VALUES
  (1, 1, 1, 4599.90),   -- Ana: Notebook
  (1, 5, 2,   39.90),   -- Ana: 2x Cabo HDMI
  (2, 3, 1,  349.90),   -- Bruno: Teclado Mecânico
  (2, 4, 1,  199.90),   -- Bruno: Mouse Gamer
  (3, 2, 1,  899.90),   -- Carla: Monitor
  (3, 6, 1,  129.90),   -- Carla: Suporte Notebook
  (4, 4, 2,  199.90),   -- Diego: 2x Mouse
  (5, 1, 1, 4599.90);   -- Eva: Notebook

-- ------------------------------------------------------------
-- Contas a Receber
-- ------------------------------------------------------------
INSERT INTO ContaReceber (id_pedido, valor, data_venc, data_pgto, situacao) VALUES
  (1, 4679.70, '2025-01-20', '2025-01-18', '3'),  -- paga
  (2,  549.80, '2025-01-25', '2025-01-24', '3'),  -- paga
  (3, 1029.80, '2025-02-15', NULL,          '1'),  -- registrada (não paga)
  (4,  399.80, '2025-03-01', NULL,          '1'),  -- registrada (não paga)
  (5, 4599.90, '2025-03-20', NULL,          '1');  -- registrada (não paga)
