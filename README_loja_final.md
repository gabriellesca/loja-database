# 🗄️ Loja Database — MySQL

Modelagem e implementação de um banco de dados relacional completo para um sistema de **loja virtual**, desenvolvido com MySQL. O projeto abrange desde a criação das tabelas com relacionamentos e restrições de integridade até consultas avançadas com VIEWs.

Projeto desenvolvido como atividade prática da disciplina de **Programação e Desenvolvimento de Banco de Dados** no curso de Tecnólogo em Análise e Desenvolvimento de Sistemas.

---

## 🗂️ Estrutura do Projeto

```
loja-database/
├── 01_criar_banco.sql    → DDL: criação do banco e tabelas
├── 02_inserir_dados.sql  → DML: inserção de dados de exemplo
├── 03_consultas.sql      → DQL: VIEWs e consultas avançadas
├── assets/
│   ├── loja_der.jpeg
│   ├── loja_tabelas.jpeg
│   └── loja_workbench.png
└── README.md
```

---

## 📸 Screenshots

**Diagrama Entidade-Relacionamento (DER)**

![DER](assets/loja_der.jpeg)

**Estrutura das tabelas no MySQL Workbench**

![Tabelas](assets/loja_tabelas.jpeg)

**Consultas e resultados**

![Workbench](assets/loja_workbench.png)

---

## 📐 Diagrama de Entidade-Relacionamento

```
Cliente ──< Pedido ──< ItemPedido >── Produto >── Categoria
                 │
                 └──< ContaReceber
```

| Tabela         | Descrição                                      |
|----------------|------------------------------------------------|
| `Cliente`      | Dados dos clientes (CPF único, e-mail único)   |
| `Categoria`    | Categorias dos produtos                        |
| `Produto`      | Catálogo de produtos com estoque e preço       |
| `Pedido`       | Pedidos realizados com status via ENUM         |
| `ItemPedido`   | Itens de cada pedido (relação N:N)             |
| `ContaReceber` | Contas geradas por pedido com controle de situação |

---

## ✨ Destaques Técnicos

- **Chaves primárias** com `AUTO_INCREMENT` em todas as tabelas
- **Chaves estrangeiras** com `FOREIGN KEY` garantindo integridade referencial
- **ENUM** para controle de estados: status do pedido e situação da conta
- **VIEWs SQL** separando lógica de consulta da estrutura de dados:
  - `vw_contas_nao_pagas` — lista contas em aberto com dias de atraso
  - `vw_resumo_pedidos` — resumo completo de pedidos com valor total calculado
- Consultas com `JOIN`, `GROUP BY`, `SUM`, `COUNT`, `DATEDIFF`

---

## 🚀 Como executar

### Pré-requisitos
- MySQL 8.0+ ou MariaDB
- MySQL Workbench (recomendado)

### Passo a passo

```sql
-- Execute na ordem:
source 01_criar_banco.sql
source 02_inserir_dados.sql
source 03_consultas.sql
```

Ou abra cada arquivo no MySQL Workbench e execute com `Ctrl+Shift+Enter`.

---

## 🛠️ Tecnologias

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=flat&logo=mysql&logoColor=white)
![MySQL Workbench](https://img.shields.io/badge/MySQL%20Workbench-4479A1?style=flat&logo=mysql&logoColor=white)

---

## 👩‍💻 Autora

**Gabrielle Simone Cunha**

[![GitHub](https://img.shields.io/badge/GitHub-gabriellesca-181717?style=flat&logo=github)](https://github.com/gabriellesca)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Gabrielle%20Simone-0A66C2?style=flat&logo=linkedin)](https://linkedin.com/in/gabrielle-simone-928062392)
[![Portfolio](https://img.shields.io/badge/Portf%C3%B3lio-gabriellesca.github.io-000?style=flat&logo=github-pages)](https://gabriellesca.github.io/meu-portfolio)
