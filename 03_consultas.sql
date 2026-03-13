-- ============================================================
--  Loja Database — DQL Script
--  Views e consultas
--  Autora: Gabrielle Simone Cunha
-- ============================================================

USE Loja;

-- ------------------------------------------------------------
-- VIEW: vw_contas_nao_pagas
-- Retorna todas as contas ainda não quitadas (situacao = '1')
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW vw_contas_nao_pagas AS
  SELECT
    cr.id_conta,
    c.nome          AS cliente,
    cr.valor,
    cr.data_venc,
    CASE cr.situacao
      WHEN '1' THEN 'Registrada'
      WHEN '2' THEN 'Cancelada'
      WHEN '3' THEN 'Paga'
    END             AS situacao,
    DATEDIFF(CURDATE(), cr.data_venc) AS dias_em_atraso
  FROM ContaReceber cr
  JOIN Pedido  p ON p.id_pedido  = cr.id_pedido
  JOIN Cliente c ON c.id_cliente = p.id_cliente
  WHERE cr.situacao = '1'
  ORDER BY cr.data_venc ASC;

-- Consultar a view
SELECT * FROM vw_contas_nao_pagas;

-- ------------------------------------------------------------
-- VIEW: vw_resumo_pedidos
-- Resumo completo dos pedidos com valor total calculado
-- ------------------------------------------------------------
CREATE OR REPLACE VIEW vw_resumo_pedidos AS
  SELECT
    p.id_pedido,
    c.nome              AS cliente,
    p.data_pedido,
    p.status,
    SUM(i.quantidade * i.preco_unit) AS valor_total,
    COUNT(i.id_item)                 AS qtd_itens
  FROM Pedido     p
  JOIN Cliente    c ON c.id_cliente = p.id_cliente
  JOIN ItemPedido i ON i.id_pedido  = p.id_pedido
  GROUP BY p.id_pedido, c.nome, p.data_pedido, p.status
  ORDER BY p.data_pedido DESC;

-- Consultar a view
SELECT * FROM vw_resumo_pedidos;

-- ------------------------------------------------------------
-- Consultas adicionais úteis
-- ------------------------------------------------------------

-- Produtos com estoque baixo (menos de 20 unidades)
SELECT nome, estoque
FROM Produto
WHERE estoque < 20
ORDER BY estoque ASC;

-- Total de vendas por categoria
SELECT
  cat.nome        AS categoria,
  SUM(i.quantidade * i.preco_unit) AS total_vendas
FROM ItemPedido i
JOIN Produto  p   ON p.id_produto   = i.id_produto
JOIN Categoria cat ON cat.id_categoria = p.id_categoria
GROUP BY cat.nome
ORDER BY total_vendas DESC;

-- Clientes com pedidos pendentes ou em processamento
SELECT DISTINCT c.nome, c.email, p.status
FROM Cliente c
JOIN Pedido  p ON p.id_cliente = c.id_cliente
WHERE p.status IN ('pendente', 'processando');
