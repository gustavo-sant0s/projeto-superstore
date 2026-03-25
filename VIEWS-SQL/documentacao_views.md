
# 📊 Documentação das Views

Este projeto utiliza **views SQL** para estruturar os dados da base *Superstore*, organizando o modelo em formato próximo ao **Star Schema**, separando **tabela fato** e **tabelas dimensão** para melhor performance e análise no Power BI.

---

## 🔹 vw_clientes

### 📌 Objetivo

Criar uma dimensão de clientes com registros únicos, eliminando duplicidades da base original.

### 🧠 Problema

A tabela `superstore` contém múltiplas linhas para o mesmo cliente (uma para cada venda).

### ⚙️ Solução

Foi utilizado `DISTINCT` para garantir que cada cliente apareça apenas uma vez.

### 📊 Estrutura

| Campo        | Descrição                      |
| ------------ | ------------------------------ |
| Cliente_ID   | Identificador único do cliente |
| Nome_Cliente | Nome do cliente                |
| Segmento     | Segmento de mercado            |

### ✅ Resultado

Tabela limpa e sem duplicidade, ideal para análises de clientes e segmentação.

---

## 🔹 vw_localidades

### 📌 Objetivo

Criar uma dimensão geográfica consolidada por Código Postal.

### 🧠 Problema

A base possui múltiplas ocorrências do mesmo `Postal_Code`, repetindo dados como cidade, estado e região.

### ⚙️ Solução

Foi utilizado:

```sql
GROUP BY ss.Postal_Code
```

E funções de agregação:

```sql
MAX(ss.Country)
MAX(ss.City)
MAX(ss.State)
MAX(ss.Region)
```

### ❓ Por que usar MAX()?

Para um mesmo `Postal_Code`, os dados de localização são **fixos e não variam**.

👉 O `MAX()` foi utilizado para:

* Atender a regra do SQL (colunas devem ser agregadas ou agrupadas)
* Retornar um valor representativo dentro do grupo
* Evitar duplicidade

✔ Não está sendo usado como cálculo de valor máximo
✔ Está sendo usado como estratégia de modelagem

### 📊 Estrutura

| Campo         | Descrição                   |
| ------------- | --------------------------- |
| Codigo_Postal | Identificador da localidade |
| Pais          | País                        |
| Cidade        | Cidade                      |
| Estado        | Estado                      |
| Regiao        | Região                      |

### ✅ Resultado

Dimensão geográfica limpa e pronta para análise.

---

## 🔹 vw_produtos

### 📌 Objetivo

Criar uma dimensão de produtos organizada por Produto_ID.

### 🧠 Problema

Os produtos aparecem repetidos na base (uma linha por venda).

### ⚙️ Solução

```sql
GROUP BY ss.Product_ID
```

Com:

```sql
MAX(ss.Product_Name)
MAX(ss.Category)
MAX(ss.Sub_Category)
```

### ❓ Por que usar MAX()?

Para um mesmo produto:

* Nome não muda
* Categoria não muda
* Subcategoria não muda

👉 O `MAX()` permite manter essas colunas sem precisar incluí-las no `GROUP BY`.

### 📊 Estrutura

| Campo        | Descrição                |
| ------------ | ------------------------ |
| Produto_ID   | Identificador do produto |
| Nome_Produto | Nome do produto          |
| Categoria    | Categoria                |
| Subcategoria | Subcategoria             |

### ✅ Resultado

Dimensão de produtos ideal para análises por categoria e desempenho.

---

## 🔹 vw_vendas

### 📌 Objetivo

Criar a tabela fato com todas as transações de venda.

### 🧠 Lógica

Cada linha representa uma venda — não há agregação.

### 📊 Estrutura

| Campo         | Descrição               |
| ------------- | ----------------------- |
| Order_ID      | Identificador do pedido |
| Data_Ordem    | Data da venda           |
| Cliente_ID    | Cliente                 |
| Produto_ID    | Produto                 |
| Quantidade    | Quantidade              |
| Valor_Venda   | Valor da venda          |
| Codigo_Postal | Localidade              |

### ✅ Resultado

Base principal para cálculo de métricas como:

* Faturamento
* Ticket médio
* Volume de vendas
* Crescimento

---

# 🧠 📌 Conclusão da Modelagem

O modelo foi estruturado da seguinte forma:

👉 **Fato:**

* vw_vendas

👉 **Dimensões:**

* vw_clientes
* vw_produtos
* vw_localidades

---

## 🚀 Benefícios

* Melhor organização dos dados
* Redução de duplicidade
* Melhor performance no Power BI
* Facilidade na criação de KPIs

---
