# Loja database (MySQL)

Relational database for an online store, from the ER diagram to the queries. Assignment for the Database Programming course in my Systems Analysis and Development degree.

![ER diagram](assets/loja_der.jpeg)

## Tables

```
Cliente ──< Pedido ──< ItemPedido >── Produto >── Categoria
               │
               └──< ContaReceber
```

| Table | What it holds |
|---|---|
| `Cliente` | customers (CPF and email are unique) |
| `Categoria` | product categories |
| `Produto` | products with price and stock |
| `Pedido` | orders, with status as an `ENUM` |
| `ItemPedido` | items in each order (resolves the N:N between orders and products) |
| `ContaReceber` | receivables generated per order, with paid / unpaid status |

Every table has an `AUTO_INCREMENT` primary key, and foreign keys keep the relationships consistent.

## Scripts

Run them in order:

1. `01_criar_banco.sql` creates the database and tables
2. `02_inserir_dados.sql` inserts sample data
3. `03_consultas.sql` creates two views and runs the queries

The views:

- `vw_contas_nao_pagas` lists unpaid bills and how many days late each one is (`DATEDIFF`)
- `vw_resumo_pedidos` summarizes each order with its calculated total (`JOIN`, `GROUP BY`, `SUM`)

```sql
source 01_criar_banco.sql
source 02_inserir_dados.sql
source 03_consultas.sql
```

In MySQL Workbench you can also open each file and run it with `Ctrl+Shift+Enter`. Needs MySQL 8.0 or newer.

| Tables in Workbench | Query results |
|---|---|
| ![Tables](assets/loja_tabelas.jpeg) | ![Workbench](assets/loja_workbench.png) |

---

Gabrielle Simone · [LinkedIn](https://www.linkedin.com/in/gabriellesca) · [GitHub](https://github.com/gabriellesca)
