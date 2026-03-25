# 📊 Projeto Superstore - SQL + Power BI

## 📌 Sobre o Projeto

Este projeto tem como objetivo analisar dados de vendas da base **Superstore**, utilizando **SQL para modelagem de dados** e **Power BI para visualização e geração de insights**.

---

## 🔗 Acesse o Dashboard

👉 [Visualizar Projeto no Power BI](https://app.powerbi.com/view?r=eyJrIjoiMGVlYTdjYjQtOTE2Ny00MWVlLThjZTktY2E5M2RhYWZlODNlIiwidCI6ImM5ZGYzMjQzLWM0MGQtNDBiMS1iNTQ3LTczZTZkZmZkMGNjMyJ9&embedImagePlaceholder=true)

---

## 📂 Base de Dados

Dataset utilizado disponível no Kaggle:

👉 [Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)

---

## 🎯 Objetivos

* Analisar faturamento e volume de vendas
* Entender o comportamento dos clientes
* Avaliar o desempenho de produtos e categorias
* Criar dashboards interativos para tomada de decisão

---

## 🛠 Tecnologias Utilizadas

* SQL (criação de views)
* Power BI
* Modelagem de Dados

---

## 🧱 Modelagem de Dados

O projeto foi estruturado utilizando conceitos de **modelagem dimensional**, separando os dados em:

### 📌 🔹 Tabela Fato

A tabela fato representa os eventos do negócio, ou seja, as **transações de vendas**.

👉 Neste projeto:

* `vw_vendas`

**Características:**

* Contém métricas quantitativas (valor, quantidade)
* Possui alta granularidade (uma linha por venda)
* Se conecta com as dimensões

---

### 📌 🔹 Tabelas Dimensão

As dimensões representam os **contextos das análises**, ou seja, descrevem os dados da tabela fato.

👉 Neste projeto:

* `vw_clientes`
* `vw_produtos`
* `vw_localidades`

**Características:**

* Contêm dados descritivos
* Baixa granularidade
* Usadas para segmentação e filtros

---

## 🔗 Relacionamento do Modelo

O modelo segue o padrão **Star Schema (Esquema Estrela)**:

* `vw_vendas` (Fato) no centro
* Conectada com:

  * Clientes
  * Produtos
  * Localidades

👉 Esse modelo melhora:

* Performance
* Organização
* Facilidade de análise

---

## ⚙️ Transformação e Tratamento dos Dados

Para estruturar o modelo, foram criadas **views SQL** com os seguintes objetivos:

* Remover duplicidades
* Organizar entidades (clientes, produtos, localização)
* Preparar os dados para análise no Power BI

### 🔥 Uso do MAX()

Em algumas views foi utilizado `MAX()` para:

* Atender a regra de agregação do SQL
* Manter colunas descritivas fora do GROUP BY
* Garantir uma única linha por entidade

👉 Importante:
O `MAX()` não foi utilizado como cálculo, mas como estratégia de modelagem, assumindo que os dados são consistentes (não variam dentro da mesma chave).

---

## 📊 Dashboards

### 🔹 Indicadores

![Indicadores](Imagens/Indicadores.png)

---

### 🔹 Produtos

![Produtos](Imagens/Produtos.png)

---

### 🔹 Clientes

![Clientes](Imagens/Clientes.png)

---

## 📈 Principais Insights

* Crescimento consistente do faturamento ao longo do tempo
* Identificação das categorias com maior volume de vendas
* Segmentação de clientes por perfil de consumo
* Análise de desempenho por região

---

## 🚀 Diferenciais do Projeto

* Uso de **views SQL para organização dos dados**
* Aplicação de **modelagem dimensional (Star Schema)**
* Estrutura escalável para novos indicadores
* Dashboard interativo no Power BI

---

## 👨‍💻 Autor

**Gustavo Santos**

🔗 [LinkedIn](https://www.linkedin.com/in/gustips/)

---

## 📌 Considerações Finais

Este projeto demonstra na prática:

* Estruturação de dados para BI
* Criação de modelo analítico eficiente
* Desenvolvimento de dashboards com foco em negócio

---
