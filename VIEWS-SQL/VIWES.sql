-- ================================
-- VIEW: CLIENTES
-- ================================
CREATE VIEW vw_clientes AS (
	SELECT DISTINCT
		ss.Customer_ID		AS Cliente_ID,
		ss.Customer_Name	AS Nome_Cliente,
		ss.Segment			AS Segmento
	FROM superstore ss
)

-- ================================
-- VIEW: LOCALIDADES
-- ================================
CREATE VIEW vw_localidades AS (
	SELECT
		ss.Postal_Code	AS Codigo_Postal,
		MAX(ss.Country)	AS Pais,
		MAX(ss.City)	AS Cidade,
		MAX(ss.State)	AS Estado,
		MAX(ss.Region)	AS Regiao
	FROM superstore ss
	GROUP BY ss.Postal_Code
)

-- ================================
-- VIEW: PRODUTOS
-- ================================
CREATE VIEW vw_produtos AS (
	SELECT
		ss.Product_ID			AS Produto_ID,
		MAX(ss.Product_Name)	AS Nome_Produto,
		MAX(ss.Category)		AS Categoria,
		MAX(ss.Sub_Category)	AS Subcategoria
	FROM superstore ss
	GROUP BY ss.Product_ID
)

-- ================================
-- VIEW: VENDAS
-- ================================
CREATE VIEW vw_vendas AS (
	SELECT
		ss.Order_ID,
		ss.Order_Date	AS Data_Ordem,
		ss.Customer_ID	AS Cliente_ID,
		ss.Product_ID	AS Produto_ID,
		ss.Quantity		AS Quantidade,
		ss.Sales		AS Valor_Venda,
		ss.Postal_Code	AS Codigo_Postal
	FROM superstore ss
)