# Análise Exploratória de E-Commerce (Olist) com SQL

Projeto de análise de dados utilizando **MySQL** sobre a base pública real da **Olist** (mais de 99 mil pedidos), com foco em responder perguntas estratégicas de negócio envolvendo faturamento, logística, meios de pagamento e satisfação do cliente.

## Ferramentas e Conceitos Aplicados
- **Banco de Dados:** MySQL 8.0 / MySQL Workbench
- **Comandos SQL:** `SELECT`, `INNER JOIN`, `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT` e funções de agregação (`COUNT`, `SUM`, `AVG`).

---

## Principais Resultados e Insights de Negócio

### 1. Categorias Líderes em Faturamento vs. Volume
- **Beleza & Saúde** lidera o faturamento total com **R$ 1.233.131,72** (9.465 itens vendidos)[cite: 16].
- **Relógios & Presentes** ocupa o 2º lugar em receita (**R$ 1.166.176,98**) com apenas 5.859 itens, demonstrando um ticket médio elevado comparado a **Cama, Mesa & Banho**, que lidera em volume (10.953 itens), mas fica em 3º lugar em faturamento (**R$ 1.023.434,76**)[cite: 16].

### 2. Concentração Regional e Custo de Frete
- A região Sudeste concentra a maior parte da demanda, liderada por **São Paulo (46.448 itens)**, **Rio de Janeiro (14.143 itens)** e **Minas Gerais (12.916 itens)**[cite: 17].
- Enquanto SP possui o menor frete médio (**R$ 15,12**), estados do Nordeste como a **Bahia** apresentam frete médio de **R$ 26,49** — um aumento de mais de 75% no custo logístico[cite: 17].

### 3. Comportamento de Pagamento
- O **Cartão de Crédito** representa a ampla maioria das transações (**76.795 pagamentos**) e possui o maior ticket médio (**R$ 163,32**), movimentando mais de **R$ 12,5 milhões**[cite: 18].
- O **Boleto Bancário** aparece em 2º lugar (**19.784 pagamentos**), com ticket médio de **R$ 145,03**[cite: 18].

### 4. Satisfação dos Clientes (Notas de 1 a 5)
- **77,1% das avaliações** são positivas (notas 4 e 5), com **57.327 notas 5** e **19.142 notas 4**[cite: 19].
- Entretanto, **11.424 avaliações receberam nota 1** (maior volume do que as notas 2 e 3 somadas), indicando um ponto crítico de atenção na experiência pós-compra[cite: 19].

### 5. Eficiência Operacional dos Pedidos
- Dos 99.441 pedidos analisados, **96.478 (97,02%)** foram entregues com sucesso (`delivered`), enquanto **625 pedidos** foram cancelados (`canceled`)[cite: 20].

---

## Estrutura do Repositório
- `analise_olist.sql`: Script completo com todas as consultas SQL comentadas.
